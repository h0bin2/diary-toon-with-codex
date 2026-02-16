import 'package:flutter/material.dart';

import '../../core/navigation/app_router.dart';
import '../../core/theme/tone_theme.dart';

class TonePreviewScreen extends StatelessWidget {
  const TonePreviewScreen({
    super.key,
    required this.current,
    required this.onChanged,
  });

  final ToneVariant current;
  final ValueChanged<ToneVariant> onChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('A+B Hybrid Tone Preview')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('기획 단계 비교용 프리뷰입니다. 변형 선택 후 MVP 흐름으로 진입하세요.'),
          const SizedBox(height: 12),
          ...ToneVariant.values.map(
            (variant) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: variant.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(variant.label, style: Theme.of(context).textTheme.titleMedium)),
                          Radio<ToneVariant>(
                            value: variant,
                            groupValue: current,
                            onChanged: (value) {
                              if (value != null) onChanged(value);
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(variant.summary),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.auth),
            child: const Text('선택 톤으로 MVP 시작'),
          ),
        ],
      ),
    );
  }
}
