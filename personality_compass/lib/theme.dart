import 'package:flutter/material.dart';

/// لوحة الألوان الأساسية. الألوان الشفافة مكتوبة بصيغة ARGB مباشرة
/// لتجنّب أي دوال مهجورة (deprecated) بين إصدارات Flutter.
class AppColors {
  const AppColors._();

  static const Color ink = Color(0xFF152A35);
  static const Color inkSoft = Color(0xFF4A606E);
  static const Color brand = Color(0xFF0F5B52);
  static const Color brandLight = Color(0xFF13A08F);
  static const Color sand = Color(0xFFF7F3EC);
  static const Color paper = Color(0xFFFFFFFF);
  static const Color line = Color(0xFFE2E8EC);
  static const Color amber = Color(0xFFC9822B);

  static const Color brandFaint = Color(0x1413A08F);
  static const Color brandSoft = Color(0x2613A08F);
  static const Color inkFaint = Color(0x0F152A35);
}

ThemeData buildAppTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: AppColors.brand,
    primary: AppColors.brand,
    secondary: AppColors.brandLight,
    brightness: Brightness.light,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.sand,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.sand,
      surfaceTintColor: AppColors.sand,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.ink,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: IconThemeData(color: AppColors.ink),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
        height: 1.35,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
        height: 1.4,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.8,
        color: AppColors.inkSoft,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.75,
        color: AppColors.inkSoft,
      ),
      labelLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.paper,
      ),
    ),
  );
}

/// بطاقة بيضاء موحّدة الشكل.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color = AppColors.paper,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: child,
    );
  }
}
