from datetime import datetime, timezone
from typing import Any, Literal
from uuid import uuid4

from fastapi import FastAPI, Header, Query, Request, status
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field


class ApiError(Exception):
    def __init__(
        self,
        *,
        status_code: int,
        code: str,
        message: str,
        retryable: bool,
        user_action: Literal["retry", "subscribe", "relogin", "contact_support", "none"],
    ) -> None:
        self.status_code = status_code
        self.code = code
        self.message = message
        self.retryable = retryable
        self.user_action = user_action


class AuthLoginRequest(BaseModel):
    provider: Literal["email", "apple", "google"]
    email: str | None = None
    password: str | None = None
    social_token: str | None = Field(default=None, alias="socialToken")

    class Config:
        populate_by_name = True


class AuthSessionResponse(BaseModel):
    user_id: str
    access_token: str
    role: Literal["user", "admin"]
    subscription_status: Literal["inactive", "active", "trialing"]


class DiaryCreateRequest(BaseModel):
    content: str
    photo_count: int = Field(ge=0)


class DiaryEntry(BaseModel):
    id: str
    content: str
    photo_count: int
    created_at: datetime


class DiaryListResponse(BaseModel):
    items: list[DiaryEntry]


class ToonGenerateRequest(BaseModel):
    type: Literal["weekly", "monthly"]


class ToonGenerationAccepted(BaseModel):
    toon_id: str
    status: Literal["queued"]


class ToonReviewRequest(BaseModel):
    feedback: str


class ToonReviewResponse(BaseModel):
    toon_id: str
    status: Literal["reviewing", "approved"]
    remaining_reviews: int


class ToonCard(BaseModel):
    id: str
    title: str
    created_at: datetime
    status: Literal["queued", "reviewing", "published"]
    review_attempts: int = 0


class ToonListResponse(BaseModel):
    items: list[ToonCard]


class ShareCreateRequest(BaseModel):
    toon_id: str


class ShareAsset(BaseModel):
    cover_url: str
    deep_link: str


class ErrorResponse(BaseModel):
    code: str
    message: str
    retryable: bool
    user_action: Literal["retry", "subscribe", "relogin", "contact_support", "none"]
    trace_id: str


app = FastAPI(title="Diary Toon API", version="0.2.0")

TOKENS: dict[str, dict[str, str]] = {}
DIARIES: list[DiaryEntry] = []
TOONS: dict[str, ToonCard] = {}


def _trace_id(request: Request) -> str:
    trace_id = getattr(request.state, "trace_id", None)
    if trace_id is None:
        trace_id = str(uuid4())
        request.state.trace_id = trace_id
    return trace_id


def _now() -> datetime:
    return datetime.now(tz=timezone.utc)


def _require_auth(authorization: str | None, request: Request) -> dict[str, str]:
    if not authorization or not authorization.startswith("Bearer "):
        raise ApiError(
            status_code=status.HTTP_401_UNAUTHORIZED,
            code="AUTH_TOKEN_EXPIRED",
            message="Authentication is required.",
            retryable=True,
            user_action="relogin",
        )

    token = authorization.removeprefix("Bearer ").strip()
    user = TOKENS.get(token)
    if user is None:
        raise ApiError(
            status_code=status.HTTP_401_UNAUTHORIZED,
            code="AUTH_TOKEN_EXPIRED",
            message="Session has expired. Please login again.",
            retryable=True,
            user_action="relogin",
        )
    return user


@app.middleware("http")
async def trace_middleware(request: Request, call_next):
    request.state.trace_id = str(uuid4())
    response = await call_next(request)
    response.headers["X-Trace-Id"] = request.state.trace_id
    return response


@app.exception_handler(ApiError)
async def api_error_handler(request: Request, exc: ApiError):
    payload = ErrorResponse(
        code=exc.code,
        message=exc.message,
        retryable=exc.retryable,
        user_action=exc.user_action,
        trace_id=_trace_id(request),
    )
    return JSONResponse(status_code=exc.status_code, content=payload.model_dump())


@app.exception_handler(RequestValidationError)
async def validation_error_handler(request: Request, exc: RequestValidationError):
    payload = ErrorResponse(
        code="VALIDATION_ERROR",
        message="Request validation failed.",
        retryable=False,
        user_action="none",
        trace_id=_trace_id(request),
    )
    return JSONResponse(status_code=status.HTTP_400_BAD_REQUEST, content=payload.model_dump())


@app.exception_handler(Exception)
async def unhandled_error_handler(request: Request, exc: Exception):
    payload = ErrorResponse(
        code="INTERNAL_SERVER_ERROR",
        message="Unexpected server error.",
        retryable=True,
        user_action="retry",
        trace_id=_trace_id(request),
    )
    return JSONResponse(status_code=status.HTTP_500_INTERNAL_SERVER_ERROR, content=payload.model_dump())


@app.post("/auth/login", response_model=AuthSessionResponse)
def login(payload: AuthLoginRequest):
    if payload.provider == "email":
        if not payload.email or not payload.password:
            raise ApiError(
                status_code=status.HTTP_401_UNAUTHORIZED,
                code="AUTH_INVALID_CREDENTIALS",
                message="Email/password are required.",
                retryable=False,
                user_action="relogin",
            )
    else:
        if not payload.social_token:
            raise ApiError(
                status_code=status.HTTP_401_UNAUTHORIZED,
                code="AUTH_INVALID_CREDENTIALS",
                message="Social token is required.",
                retryable=False,
                user_action="relogin",
            )

    user_id = payload.email or f"{payload.provider}-user"
    role: Literal["user", "admin"] = "admin" if payload.email == "admin@diarytoon.app" else "user"
    subscription_status: Literal["inactive", "active", "trialing"] = (
        "active" if role == "admin" or (payload.email and payload.email.endswith("@pro.diarytoon.app")) else "inactive"
    )

    access_token = f"token-{uuid4()}"
    TOKENS[access_token] = {
        "user_id": user_id,
        "role": role,
        "subscription_status": subscription_status,
    }

    return AuthSessionResponse(
        user_id=user_id,
        access_token=access_token,
        role=role,
        subscription_status=subscription_status,
    )


@app.post("/diaries", response_model=DiaryEntry, status_code=status.HTTP_201_CREATED)
def create_diary(payload: DiaryCreateRequest, request: Request, authorization: str | None = Header(default=None)):
    _require_auth(authorization, request)

    diary = DiaryEntry(id=f"diary-{uuid4()}", content=payload.content, photo_count=payload.photo_count, created_at=_now())
    DIARIES.append(diary)
    return diary


@app.get("/diaries", response_model=DiaryListResponse)
def list_diaries(
    request: Request,
    authorization: str | None = Header(default=None),
    from_: str | None = Query(default=None, alias="from"),
    to: str | None = None,
):
    _require_auth(authorization, request)

    # MVP skeleton keeps in-memory list and does not filter by date yet.
    _ = (from_, to)
    return DiaryListResponse(items=DIARIES)


@app.post("/toons/generate", response_model=ToonGenerationAccepted, status_code=status.HTTP_202_ACCEPTED)
def generate_toon(
    payload: ToonGenerateRequest,
    request: Request,
    authorization: str | None = Header(default=None),
):
    user = _require_auth(authorization, request)
    role = user["role"]
    subscription_status = user["subscription_status"]
    if role != "admin" and subscription_status not in {"active", "trialing"}:
        raise ApiError(
            status_code=status.HTTP_402_PAYMENT_REQUIRED,
            code="SUBSCRIPTION_REQUIRED",
            message="Subscription required to generate toons.",
            retryable=False,
            user_action="subscribe",
        )

    toon = ToonCard(
        id=f"toon-{uuid4()}",
        title=f"{payload.type} diary toon",
        created_at=_now(),
        status="queued",
        review_attempts=0,
    )
    TOONS[toon.id] = toon
    return ToonGenerationAccepted(toon_id=toon.id, status="queued")


@app.post("/toons/{toonId}/review", response_model=ToonReviewResponse)
def submit_review(
    toonId: str,
    payload: ToonReviewRequest,
    request: Request,
    authorization: str | None = Header(default=None),
):
    _require_auth(authorization, request)
    if toonId not in TOONS:
        raise ApiError(
            status_code=status.HTTP_404_NOT_FOUND,
            code="TOON_NOT_FOUND",
            message="Requested toon was not found.",
            retryable=False,
            user_action="none",
        )

    toon = TOONS[toonId]
    _ = payload.feedback
    toon.review_attempts += 1
    if toon.review_attempts > 3:
        raise ApiError(
            status_code=status.HTTP_409_CONFLICT,
            code="GENERATION_REVIEW_LIMIT_EXCEEDED",
            message="Review attempt limit exceeded.",
            retryable=False,
            user_action="subscribe",
        )

    toon.status = "approved" if toon.review_attempts >= 3 else "reviewing"
    return ToonReviewResponse(toon_id=toon.id, status=toon.status, remaining_reviews=max(0, 3 - toon.review_attempts))


@app.get("/toons", response_model=ToonListResponse)
def list_toons(
    request: Request,
    sort: Literal["latest", "oldest", "most_viewed"] = "latest",
    authorization: str | None = Header(default=None),
):
    _require_auth(authorization, request)
    items = list(TOONS.values())
    if sort == "oldest":
        items.sort(key=lambda item: item.created_at)
    else:
        items.sort(key=lambda item: item.created_at, reverse=True)
    return ToonListResponse(items=items)


@app.post("/shares", response_model=ShareAsset, status_code=status.HTTP_201_CREATED)
def create_share(
    payload: ShareCreateRequest,
    request: Request,
    authorization: str | None = Header(default=None),
):
    _require_auth(authorization, request)
    if payload.toon_id not in TOONS:
        raise ApiError(
            status_code=status.HTTP_404_NOT_FOUND,
            code="TOON_NOT_FOUND",
            message="Requested toon was not found.",
            retryable=False,
            user_action="none",
        )

    return ShareAsset(
        cover_url=f"https://cdn.example.com/toons/{payload.toon_id}/cover.png",
        deep_link=f"diarytoon://toons/{payload.toon_id}",
    )


@app.get("/health")
def health() -> dict[str, Any]:
    return {"status": "ok"}
