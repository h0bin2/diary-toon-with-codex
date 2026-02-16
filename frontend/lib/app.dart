import 'package:flutter/material.dart';

import 'core/mock/mock_api_client.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/tone_theme.dart';

class DiaryToonApp extends StatefulWidget {
  const DiaryToonApp({super.key});

  @override
  State<DiaryToonApp> createState() => _DiaryToonAppState();
}

class _DiaryToonAppState extends State<DiaryToonApp> {
  final apiClient = MockDiaryToonApiClient();
  ToneVariant variant = ToneVariant.balancedMomentum;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diary Toon MVP',
      theme: buildTheme(variant),
      initialRoute: AppRoutes.tonePreview,
      onGenerateRoute: (settings) => AppRouter.routeFor(
        settings,
        apiClient,
        currentVariant: variant,
        onToneVariantChanged: (selected) => setState(() => variant = selected),
      ),
    );
  }
}
