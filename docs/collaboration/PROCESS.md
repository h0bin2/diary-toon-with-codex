# Diary Toon 협업 프로세스 (Agent 기반)

## 0) 목표
- PRD 기준으로 기능을 구현한다.
- 프론트/백엔드는 코드가 아니라 `Contract`로 소통한다.
- 요구사항 충돌 시 구현보다 PRD 변경 승인 절차를 우선한다.

## 1) 협업 산출물 (Single Source of Truth)
- 제품 요구사항: `/Users/hyeongbinham/poc/01.diary-toon/PRD.md`
- 버전 이력: `/Users/hyeongbinham/poc/01.diary-toon/PRD/versions/*`
- API 계약: `/Users/hyeongbinham/poc/01.diary-toon/contracts/openapi.yaml`
- 에러 계약: `/Users/hyeongbinham/poc/01.diary-toon/contracts/error-codes.md`
- UI 상태 계약: `/Users/hyeongbinham/poc/01.diary-toon/contracts/ui-states.md`
- 협업 규칙: `/Users/hyeongbinham/poc/01.diary-toon/docs/collaboration/INTERFACE.md`
- PRD 변경요청: `/Users/hyeongbinham/poc/01.diary-toon/docs/collaboration/CHANGE_REQUEST.md`
- 인수인계 템플릿: `/Users/hyeongbinham/poc/01.diary-toon/docs/handoffs/TEMPLATE.md`
- 버전관리/TDD 규칙: `/Users/hyeongbinham/poc/01.diary-toon/docs/versioning/VERSION_CONTROL_AND_TDD.md`
- 커밋 기록: `/Users/hyeongbinham/poc/01.diary-toon/docs/versioning/COMMIT_LOG.md`
- 에이전트 전달 템플릿: `/Users/hyeongbinham/poc/01.diary-toon/docs/agent-workflow/DELIVERY_NOTE_TEMPLATE.md`

## 2) 역할 분리
- Frontend Agent: `/Users/hyeongbinham/poc/01.diary-toon/frontend/*`
- Backend Agent: `/Users/hyeongbinham/poc/01.diary-toon/backend/*`
- Manager Agent: PRD 정합성, 계약 변경 승인, 릴리스 게이트 관리

## 3) 개발 흐름 (표준)
1. PRD 확인: 구현 요청이 `/Users/hyeongbinham/poc/01.diary-toon/PRD.md`와 일치하는지 검증
2. Contract 선반영: API/에러/UI 상태를 `contracts/*`에 먼저 반영
3. 병렬 개발: 프론트/백엔드가 같은 계약을 기준으로 각자 구현
4. 계약 검증: 브레이킹 체인지 여부, 에러 envelope, UI 상태 처리 점검
5. 인수인계 작성: `/Users/hyeongbinham/poc/01.diary-toon/docs/handoffs/YYYY-MM-DD.md`
6. 머지: 게이트 통과 시 머지, 실패 시 계약/PRD부터 수정

## 4) PRD 충돌 처리 (Change Gate)
1. 충돌 감지: 요청사항이 PRD와 다르면 즉시 구현 중지
2. 변경요청 작성: `/Users/hyeongbinham/poc/01.diary-toon/docs/collaboration/CHANGE_REQUEST.md`
3. 승인 결정: 승인 전 코드 반영 금지
4. 승인 후 반영 순서: PRD 버전 생성 -> PRD.md 최신화 -> contracts 업데이트 -> 구현 재개

## 5) 브레이킹 체인지 판정 기준
- 엔드포인트/필드 삭제
- required/optional 변경
- 타입 또는 enum 값 변경
- 에러코드 의미 변경
- 인증/권한 정책 변경

## 6) 머지 체크리스트
- PRD 정합성 확인 완료
- `contracts/*` 업데이트 필요 여부 반영
- 에러 필드(`code`, `message`, `retryable`, `user_action`, `trace_id`) 유지
- UI 상태(`loading`, `empty`, `error_retryable`, `error_blocking`) 처리 확인
- handoff 문서 작성 완료

## 7) 운영 원칙
- `/Users/hyeongbinham/poc/01.diary-toon/PRD.md`는 항상 최신 버전 문서와 동기화
- PRD 버전은 덮어쓰기 금지, 항상 신규 파일 생성
- 기능 구현보다 계약 정합성 유지가 우선
