# Frontend Workspace

- Platform: Flutter (iOS/Android)
- Must follow contracts in `../contracts/*`
- Do not infer backend behavior outside contract files

## MVP Skeleton (2026-02-16)

- `lib/core/contracts/*`: OpenAPI-based API client interface, error envelope, canonical UI state mapping
- `lib/core/mock/mock_api_client.dart`: fake implementation for state transitions before real backend integration
- `lib/core/navigation/app_router.dart`: route wiring for MVP screens
- `lib/features/auth/*`: auth entry skeleton
- `lib/features/diary/*`: diary write skeleton (text + photo count)
- `lib/features/toon/*`: manual generation/review skeleton
- `lib/features/gallery/*`: gallery list + sort + retryable error handling skeleton
- `lib/features/settings/*`: privacy default and subscription state skeleton

## Run Notes

1. Ensure Flutter SDK is installed.
2. From `frontend/`, run `flutter pub get`.
3. Run with `flutter run` on iOS/Android simulator.

Current code is scaffold-first and mock-driven; real network wiring must be added from `contracts/openapi.yaml` without backend behavior assumptions.
