class ErrorEnvelope {
  const ErrorEnvelope({
    required this.code,
    required this.message,
    required this.retryable,
    required this.userAction,
    required this.traceId,
  });

  final String code;
  final String message;
  final bool retryable;
  final String userAction;
  final String traceId;

  factory ErrorEnvelope.fromJson(Map<String, dynamic> json) {
    return ErrorEnvelope(
      code: json['code'] as String? ?? 'UNKNOWN_ERROR',
      message: json['message'] as String? ?? 'Unexpected error',
      retryable: json['retryable'] as bool? ?? false,
      userAction: json['user_action'] as String? ?? 'none',
      traceId: json['trace_id'] as String? ?? 'trace-unavailable',
    );
  }
}
