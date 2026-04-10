import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary
  static const Color primaryBackground = Color(0xFFFFFFFF);
  static const Color cardSurfaceLight = Color(0xFFE8F4FD);
  static const Color cardSurfaceMedium = Color(0xFFD1EAF8);
  static const Color primaryCTA = Color(0xFF4A90D9);
  static const Color primaryCTADark = Color(0xFF2176AE);
  static const Color deepHeading = Color(0xFF1A3C6E);
  static const Color secondarySurface = Color(0xFFF5F7FA);

  // Blue Palette (for gradients and accents)
  static const Color blue50 = Color(0xFFEFF6FF);
  static const Color blue100 = Color(0xFFDBEAF8);
  static const Color blue200 = Color(0xFFC7DDF2);
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color blue600 = Color(0xFF2563EB);
  static const Color blue700 = Color(0xFF1D4ED8);
  static const Color blue900 = Color(0xFF1E3A8A);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Text
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textInverse = Color(0xFFFFFFFF);

  // Borders & Dividers
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color borderMedium = Color(0xFFD1EAF8);
  static const Color divider = Color(0xFFF3F4F6);

  // Shadows
  static const Color shadowColor = Color(0xFF000000);

  // Legacy/Alias colors for compatibility
  static const Color primary = primaryCTA;
  static const Color secondary = Color(0xFF06B6D4);
  static const Color tertiary = Color(0xFF8B5CF6);
  static const Color surface = Color(0xFFF5F7FA);
  static const Color border = borderMedium;

  // Gradients
  static const List<Color> primaryGradient = [primaryCTA, primaryCTADark];
  static const List<Color> secondaryGradient = [secondary, blue500];
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

class AppRadius {
  static const double card = 16;
  static const double input = 12;
  static const double button = 12;
  static const double chip = 24;
  static const double avatar = 50;
}

class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
}

class AppCurves {
  static const Curve easeOutCubic = Cubic(0.215, 0.61, 0.355, 1);
  static const Curve easeInOutCubic = Cubic(0.645, 0.045, 0.355, 1);
  static const Curve elasticOut = Cubic(0.175, 0.885, 0.32, 1.275);
  static const Curve backOut = Cubic(0.175, 0.885, 0.32, 1.275);
}

class AppShadows {
  static BoxShadow small = BoxShadow(
    color: AppColors.shadowColor.withOpacity(0.06),
    blurRadius: 4,
    offset: const Offset(0, 2),
  );

  static BoxShadow medium = BoxShadow(
    color: AppColors.shadowColor.withOpacity(0.08),
    blurRadius: 8,
    offset: const Offset(0, 4),
  );

  static BoxShadow large = BoxShadow(
    color: AppColors.shadowColor.withOpacity(0.10),
    blurRadius: 16,
    offset: const Offset(0, 8),
  );

  static List<BoxShadow> blueTinted = [
    BoxShadow(
      color: AppColors.primaryCTA.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> blueGlow = [
    BoxShadow(
      color: AppColors.primaryCTA.withOpacity(0.15),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> blueSoft = [
    BoxShadow(
      color: AppColors.primaryCTA.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
}

class AppTextStyles {
  static TextStyle heading1(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return GoogleFonts.poppins(
      fontSize: isMobile ? 24 : 32,
      fontWeight: FontWeight.w700,
      color: AppColors.deepHeading,
      height: 1.2,
    );
  }

  static TextStyle heading2(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return GoogleFonts.poppins(
      fontSize: isMobile ? 20 : 28,
      fontWeight: FontWeight.w600,
      color: AppColors.deepHeading,
      height: 1.3,
    );
  }

  static TextStyle heading3(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return GoogleFonts.poppins(
      fontSize: isMobile ? 16 : 24,
      fontWeight: FontWeight.w600,
      color: AppColors.deepHeading,
      height: 1.4,
    );
  }

  static TextStyle bodyLarge(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return GoogleFonts.inter(
      fontSize: isMobile ? 13 : 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      height: 1.5,
    );
  }

  static TextStyle bodyMedium(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return GoogleFonts.inter(
      fontSize: isMobile ? 12 : 13,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      height: 1.5,
    );
  }

  static TextStyle bodySmall(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.textTertiary,
      height: 1.4,
    );
  }

  static TextStyle label(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
      letterSpacing: 0.5,
    );
  }

  static TextStyle button(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textInverse,
      height: 1.4,
    );
  }
}

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.primaryBackground,
      primaryColor: AppColors.primaryCTA,
      fontFamily: 'Inter',
      textTheme: TextTheme(
        displayLarge: AppTextStyles.heading1(context),
        displayMedium: AppTextStyles.heading2(context),
        displaySmall: AppTextStyles.heading3(context),
        bodyLarge: AppTextStyles.bodyLarge(context),
        bodyMedium: AppTextStyles.bodyMedium(context),
        bodySmall: AppTextStyles.bodySmall(context),
        labelMedium: AppTextStyles.label(context),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.primaryBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.borderLight, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.borderLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.primaryCTA, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
        hintStyle: GoogleFonts.inter(
          color: AppColors.textTertiary,
          fontSize: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryCTA,
          foregroundColor: AppColors.textInverse,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          elevation: 0,
          textStyle: AppTextStyles.button(context),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryCTA,
          side: const BorderSide(color: AppColors.borderMedium, width: 1),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          textStyle: AppTextStyles.button(context),
        ),
      ),
    );
  }
}
