import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFF5F6F1);
  static const card = Colors.white;
  static const text = Color(0xFF17211C);
  static const textSecondary = Color(0xFF3C4742);
  static const textMuted = Color(0xFF5B6660);
  static const textMutedAlt = Color(0xFF5F6862);

  static const green = Color(0xFF1F7A55);
  static const greenDark = Color(0xFF155A3E);

  static const border = Color(0xFFE1E5DB);
  static const borderChip = Color(0xFFD3D8CE);
  static const borderButton = Color(0xFFCBD3C6);
  static const progressTrack = Color(0xFFE3E7DE);

  static const disabled = Color(0xFFE6E8E2);
  static const disabledBottom = Color(0xFFD2D6CE);

  static const againBg = Color(0xFFFDECEA);
  static const againBorder = Color(0xFFF1B9B2);
  static const againText = Color(0xFFA3261C);

  static const hardBg = Color(0xFFFFF1D9);
  static const hardBorder = Color(0xFFF0CE8E);
  static const hardText = Color(0xFF8A5200);

  static const easyBg = Color(0xFFE5EDFF);
  static const easyBorder = Color(0xFFB4C8F5);
  static const easyText = Color(0xFF1F4DB5);

  // Элементы и состояния по ролям из вёрстки
  static const divider = Color(0xFFEEF0EA);
  static const iconButtonBg = Color(0xFFE7EAE2);
  static const inputDisabledBg = Color(0xFFECEEE8);
  static const inputDisabledBorder = Color(0xFFDDE1D8);
  static const noteBg = Color(0xFFE5EDFF);
  static const noteText = Color(0xFF1F3F8F);
}


ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green)
        .copyWith(primary: AppColors.green),
    scaffoldBackgroundColor: AppColors.background,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
  );
}