import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayLg = GoogleFonts.inter(
    fontSize: 32, fontWeight: FontWeight.w700,
    letterSpacing: -0.02 * 32, color: AppColors.onSurface,
  );
  static TextStyle headlineMd = GoogleFonts.inter(
    fontSize: 24, fontWeight: FontWeight.w600,
    letterSpacing: -0.01 * 24, color: AppColors.onSurface,
  );
  static TextStyle headlineSm = GoogleFonts.inter(
    fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.onSurface,
  );
  static TextStyle titleLg = GoogleFonts.inter(
    fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.onSurface,
  );
  static TextStyle bodyLg = GoogleFonts.inter(
    fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.onSurface,
  );
  static TextStyle bodyMd = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.onSurface,
  );
  static TextStyle bodySm = GoogleFonts.inter(
    fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.onSurface,
  );
  static TextStyle labelMd = GoogleFonts.inter(
    fontSize: 12, fontWeight: FontWeight.w600,
    letterSpacing: 0.05 * 12, color: AppColors.onSurfaceVariant,
  );
  static TextStyle button = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onPrimary,
  );
}
