import 'package:flutter/material.dart';

import '../../features/auth/auth_screen.dart';
import '../../features/diary/diary_write_screen.dart';
import '../../features/gallery/gallery_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/tone_preview/tone_preview_screen.dart';
import '../../features/toon/toon_generation_screen.dart';
import '../contracts/api_client.dart';
import '../theme/tone_theme.dart';

class AppRoutes {
  static const tonePreview = '/tone';
  static const auth = '/auth';
  static const diary = '/diary';
  static const toon = '/toon';
  static const gallery = '/gallery';
  static const settings = '/settings';
}

class AppRouter {
  static Route<dynamic> routeFor(
    RouteSettings settings,
    DiaryToonApiClient apiClient, {
    required ToneVariant currentVariant,
    required ValueChanged<ToneVariant> onToneVariantChanged,
  }) {
    switch (settings.name) {
      case AppRoutes.tonePreview:
        return MaterialPageRoute(
          builder: (_) => TonePreviewScreen(
            current: currentVariant,
            onChanged: onToneVariantChanged,
          ),
        );
      case AppRoutes.auth:
        return MaterialPageRoute(builder: (_) => AuthScreen(apiClient: apiClient));
      case AppRoutes.diary:
        return MaterialPageRoute(builder: (_) => DiaryWriteScreen(apiClient: apiClient));
      case AppRoutes.toon:
        return MaterialPageRoute(builder: (_) => ToonGenerationScreen(apiClient: apiClient));
      case AppRoutes.gallery:
        return MaterialPageRoute(builder: (_) => GalleryScreen(apiClient: apiClient));
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => TonePreviewScreen(
            current: currentVariant,
            onChanged: onToneVariantChanged,
          ),
        );
    }
  }
}
