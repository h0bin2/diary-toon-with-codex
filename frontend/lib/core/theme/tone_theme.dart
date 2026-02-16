import 'package:flutter/material.dart';

enum ToneVariant {
  cozyActionLight,
  balancedMomentum,
  studioDrive,
}

extension ToneVariantMeta on ToneVariant {
  String get label {
    switch (this) {
      case ToneVariant.cozyActionLight:
        return 'A+ B (Calm First)';
      case ToneVariant.balancedMomentum:
        return 'A+ B (Balanced)';
      case ToneVariant.studioDrive:
        return 'A+ B (Action First)';
    }
  }

  String get summary {
    switch (this) {
      case ToneVariant.cozyActionLight:
        return '일기/프라이버시 안정감 우선, 생성 단계만 강한 CTA';
      case ToneVariant.balancedMomentum:
        return '감정 안정감과 생성 완료 유도를 균형 있게 배치';
      case ToneVariant.studioDrive:
        return '생성/공유 전환 중심, 카피와 정보 위계를 더 직접적으로 구성';
    }
  }

  Color get accent {
    switch (this) {
      case ToneVariant.cozyActionLight:
        return const Color(0xFF4C7B67);
      case ToneVariant.balancedMomentum:
        return const Color(0xFF2E6E9E);
      case ToneVariant.studioDrive:
        return const Color(0xFF1D5B84);
    }
  }

  Color get surfaceTint {
    switch (this) {
      case ToneVariant.cozyActionLight:
        return const Color(0xFFF3F6F1);
      case ToneVariant.balancedMomentum:
        return const Color(0xFFF1F5F8);
      case ToneVariant.studioDrive:
        return const Color(0xFFEEF4F9);
    }
  }
}

ThemeData buildTheme(ToneVariant variant) {
  final scheme = ColorScheme.fromSeed(
    seedColor: variant.accent,
    brightness: Brightness.light,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: variant.surfaceTint,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: scheme.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
