import 'package:flutter/material.dart';

/// -----------------------------
/// 🎨 WARNA STANDAR APLIKASI
/// -----------------------------
class AppColors {
  static const Color primary = Colors.blue; // Biru utama
  static const Color secondary = Color.fromRGBO(255, 152, 0, 100); // Oranye aksen
  static const Color background = Color.fromRGBO(245, 245, 245, 100); // Abu terang
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color border = Color(0xFFDDDDDD);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
}

/// -----------------------------
/// 🔤 GAYA TEKS STANDAR
/// -----------------------------
class AppTextStyle {
  static const TextStyle title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

/// -----------------------------
/// 🔘 GAYA TOMBOL STANDAR
/// -----------------------------
class AppButtonStyle {
  static final ButtonStyle primaryButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    textStyle: AppTextStyle.button,
    minimumSize: const Size(120, 48),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static final ButtonStyle secondaryButton = OutlinedButton.styleFrom(
    foregroundColor: AppColors.primary,
    side: const BorderSide(color: AppColors.primary, width: 2),
    textStyle: AppTextStyle.button.copyWith(color: AppColors.primary),
    minimumSize: const Size(120, 48),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

/// -----------------------------
/// 🧱 SPACING & PADDING STANDAR
/// -----------------------------
class AppSpacing {
  static const double small = 8.0;
  static const double medium = 16.0;
  static const double large = 24.0;
}
