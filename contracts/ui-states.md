# UI State Contract

Frontend state handling must be consistent across endpoints.

## Canonical states
- `idle`: no request yet
- `loading`: request in progress
- `success`: response accepted
- `empty`: valid success with no content
- `partial_failure`: some content available but a dependent action failed
- `error_retryable`: failure with retry path
- `error_blocking`: failure without immediate retry path

## Screen-specific expectations
- Gallery screen:
  - empty: show first-create CTA
  - partial_failure: list cached cards and show sync warning
- Generation flow:
  - loading: show job queued/progress message
  - error_retryable: show retry button and last trace_id
  - error_blocking: show subscribe or support CTA
- Cold storage diary fetch:
  - loading can exceed normal API threshold and must show restore notice
