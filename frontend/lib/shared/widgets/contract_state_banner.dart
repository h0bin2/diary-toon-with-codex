import 'package:flutter/material.dart';

import '../../core/contracts/error_envelope.dart';
import '../../core/contracts/ui_state.dart';

class ContractStateBanner extends StatelessWidget {
  const ContractStateBanner({
    super.key,
    required this.state,
    this.error,
    this.onRetry,
  });

  final RequestUiState state;
  final ErrorEnvelope? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case RequestUiState.loading:
        return const ListTile(
          leading: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          title: Text('loading'),
        );
      case RequestUiState.empty:
        return const ListTile(title: Text('empty'));
      case RequestUiState.partialFailure:
        return const ListTile(title: Text('partial_failure'));
      case RequestUiState.errorRetryable:
        return ListTile(
          title: const Text('error_retryable'),
          subtitle: Text('${error?.message ?? 'retry available'} / trace: ${error?.traceId ?? '-'}'),
          trailing: TextButton(onPressed: onRetry, child: const Text('Retry')),
        );
      case RequestUiState.errorBlocking:
        return ListTile(
          title: const Text('error_blocking'),
          subtitle: Text('${error?.message ?? 'blocking error'} / action: ${error?.userAction ?? 'none'}'),
        );
      case RequestUiState.idle:
      case RequestUiState.success:
        return const SizedBox.shrink();
    }
  }
}
