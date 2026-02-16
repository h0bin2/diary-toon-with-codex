# Error Code Contract

All API errors must follow this envelope:

```json
{
  "code": "GENERATION_FAILED",
  "message": "Generation failed. Please retry.",
  "retryable": true,
  "user_action": "retry",
  "trace_id": "string"
}
```

## Required fields
- `code`: stable identifier, never reused with different semantics
- `message`: user-facing fallback message
- `retryable`: whether user can retry immediately
- `user_action`: one of `retry`, `subscribe`, `relogin`, `contact_support`, `none`
- `trace_id`: backend trace correlation id

## Initial error code set
- `AUTH_INVALID_CREDENTIALS`: retryable=false, user_action=relogin
- `AUTH_TOKEN_EXPIRED`: retryable=true, user_action=relogin
- `VALIDATION_ERROR`: retryable=false, user_action=none
- `SUBSCRIPTION_REQUIRED`: retryable=false, user_action=subscribe
- `GENERATION_FAILED`: retryable=true, user_action=retry
- `GENERATION_REVIEW_LIMIT_EXCEEDED`: retryable=false, user_action=subscribe
- `TOON_NOT_FOUND`: retryable=false, user_action=none
- `SHARE_LINK_EXPIRED`: retryable=true, user_action=retry
- `COLD_STORAGE_RESTORE_IN_PROGRESS`: retryable=true, user_action=none
- `INTERNAL_SERVER_ERROR`: retryable=true, user_action=retry
