import 'package:flutter/material.dart';

import '../../core/contracts/api_client.dart';
import '../../core/contracts/ui_state.dart';
import '../../core/navigation/app_router.dart';
import '../../shared/widgets/contract_state_banner.dart';

class DiaryWriteScreen extends StatefulWidget {
  const DiaryWriteScreen({super.key, required this.apiClient});

  final DiaryToonApiClient apiClient;

  @override
  State<DiaryWriteScreen> createState() => _DiaryWriteScreenState();
}

class _DiaryWriteScreenState extends State<DiaryWriteScreen> {
  final TextEditingController controller = TextEditingController();
  RequestUiState state = RequestUiState.idle;
  int photoCount = 0;

  Future<void> _saveDiary() async {
    setState(() => state = RequestUiState.loading);
    await widget.apiClient.createDiary(content: controller.text, photoCount: photoCount);
    if (!mounted) return;
    setState(() => state = RequestUiState.success);
    Navigator.pushNamed(context, AppRoutes.toon);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Diary Write')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Write today diary'),
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            DropdownButton<int>(
              value: photoCount,
              items: const [0, 1, 2, 3]
                  .map((count) => DropdownMenuItem<int>(value: count, child: Text('Photos: $count')))
                  .toList(),
              onChanged: (value) => setState(() => photoCount = value ?? 0),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _saveDiary, child: const Text('Save Diary')),
            const SizedBox(height: 16),
            ContractStateBanner(state: state),
          ],
        ),
      ),
    );
  }
}
