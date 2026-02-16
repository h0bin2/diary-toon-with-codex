enum RequestUiState {
  idle,
  loading,
  success,
  empty,
  partialFailure,
  errorRetryable,
  errorBlocking,
}

extension RequestUiStateName on RequestUiState {
  String get contractName {
    switch (this) {
      case RequestUiState.idle:
        return 'idle';
      case RequestUiState.loading:
        return 'loading';
      case RequestUiState.success:
        return 'success';
      case RequestUiState.empty:
        return 'empty';
      case RequestUiState.partialFailure:
        return 'partial_failure';
      case RequestUiState.errorRetryable:
        return 'error_retryable';
      case RequestUiState.errorBlocking:
        return 'error_blocking';
    }
  }
}
