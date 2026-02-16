import 'package:flutter/material.dart';

import '../../core/contracts/api_client.dart';
import '../../core/contracts/error_envelope.dart';
import '../../core/contracts/ui_state.dart';
import '../../core/navigation/app_router.dart';
import '../../shared/widgets/contract_state_banner.dart';

class ToonGenerationScreen extends StatefulWidget {
  const ToonGenerationScreen({super.key, required this.apiClient});

  final DiaryToonApiClient apiClient;

  @override
  State<ToonGenerationScreen> createState() => _ToonGenerationScreenState();
}

class _ToonGenerationScreenState extends State<ToonGenerationScreen> {
  RequestUiState state = RequestUiState.idle;
  ErrorEnvelope? error;

  Future<void> _generate() async {
    setState(() {
      state = RequestUiState.loading;
      error = null;
    });

    await widget.apiClient.requestToonGeneration(type: 'weekly');
    if (!mounted) return;
    setState(() => state = RequestUiState.success);
  }

  void _simulateBlockingError() {
    setState(() {
      state = RequestUiState.errorBlocking;
      error = const ErrorEnvelope(
        code: 'SUBSCRIPTION_REQUIRED',
        message: 'Subscription required to generate more toons.',
        retryable: false,
        userAction: 'subscribe',
        traceId: 'trace-subscription-001',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toon Generation & Review')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Weekly/Monthly manual generation and review flow skeleton'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _generate, child: const Text('Generate Weekly Toon')),
            OutlinedButton(onPressed: _simulateBlockingError, child: const Text('Simulate Blocking Error')),
            const SizedBox(height: 16),
            ContractStateBanner(state: state, error: error, onRetry: _generate),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.gallery),
              child: const Text('Go to Gallery'),
            ),
          ],
        ),
      ),
    );
  }
}
