import 'package:flutter/material.dart';

import '../../core/contracts/api_client.dart';
import '../../core/contracts/error_envelope.dart';
import '../../core/contracts/ui_state.dart';
import '../../core/models/models.dart';
import '../../core/navigation/app_router.dart';
import '../../shared/widgets/contract_state_banner.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key, required this.apiClient});

  final DiaryToonApiClient apiClient;

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  RequestUiState state = RequestUiState.idle;
  List<ToonCard> toons = const [];
  String sort = 'latest';
  ErrorEnvelope? error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      state = RequestUiState.loading;
      error = null;
    });

    try {
      final items = await widget.apiClient.listToons(sort: sort);
      if (!mounted) return;
      setState(() {
        toons = items;
        state = items.isEmpty ? RequestUiState.empty : RequestUiState.success;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        state = RequestUiState.errorRetryable;
        error = const ErrorEnvelope(
          code: 'GENERATION_FAILED',
          message: 'Failed to sync gallery. Please retry.',
          retryable: true,
          userAction: 'retry',
          traceId: 'trace-gallery-001',
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gallery')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButton<String>(
              value: sort,
              items: const ['latest', 'oldest', 'most_viewed']
                  .map((value) => DropdownMenuItem<String>(value: value, child: Text('Sort: $value')))
                  .toList(),
              onChanged: (value) {
                setState(() => sort = value ?? 'latest');
                _load();
              },
            ),
            ContractStateBanner(state: state, error: error, onRetry: _load),
            const SizedBox(height: 8),
            if (state == RequestUiState.success)
              Expanded(
                child: ListView.builder(
                  itemCount: toons.length,
                  itemBuilder: (context, index) {
                    final toon = toons[index];
                    return ListTile(
                      title: Text(toon.title),
                      subtitle: Text(toon.createdAtLabel),
                    );
                  },
                ),
              ),
            if (state == RequestUiState.empty)
              const Expanded(child: Center(child: Text('첫 웹툰을 생성해보세요.'))),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
              child: const Text('Go to Settings'),
            ),
          ],
        ),
      ),
    );
  }
}
