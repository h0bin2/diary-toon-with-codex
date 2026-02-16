# Diary Toon Backend (MVP Skeleton)

## Scope
- Contract-first implementation for the MVP endpoints in `../contracts/openapi.yaml`.
- In-memory skeleton only (no DB, no external model/payment service).
- Centralized error envelope aligned with `../contracts/error-codes.md`.

## Implemented endpoints
- `POST /auth/login`
- `POST /diaries`
- `GET /diaries`
- `POST /toons/generate`
- `POST /toons/{toonId}/review`
- `GET /toons`
- `POST /shares`
- `GET /health`

## Run
```bash
cd backend
python3 -m pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

## Notes
- Generation gate: allowed when role is `admin` or subscription is `active|trialing`.
- Review attempts: max 3, then `GENERATION_REVIEW_LIMIT_EXCEEDED`.
- All errors are emitted with `code`, `message`, `retryable`, `user_action`, `trace_id`.
