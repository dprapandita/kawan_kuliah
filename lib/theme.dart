import 'package:material_ui/material_ui.dart';

/// Semua warna aplikasi ada di sini supaya mode terang & gelap konsisten.
class Palette {
  const Palette({
    required this.primary,
    required this.primaryStrong,
    required this.pageBg,
    required this.surface,
    required this.softBg,
    required this.headerBg,
    required this.cardBg,
    required this.cardAlt,
    required this.border,
    required this.textPrimary,
    required this.textBody,
    required this.textMuted,
    required this.textFaint,
    required this.danger,
    required this.success,
    required this.warning,
    required this.navBg,
    required this.disabledBg,
    required this.track,
    required this.shadow,
  });

  final Color primary;
  final Color primaryStrong;
  final Color pageBg;
  final Color surface;
  final Color softBg;
  final Color headerBg;
  final Color cardBg;
  final Color cardAlt;
  final Color border;
  final Color textPrimary;
  final Color textBody;
  final Color textMuted;
  final Color textFaint;
  final Color danger;
  final Color success;
  final Color warning;
  final Color navBg;
  final Color disabledBg;
  final Color track;
  final Color shadow;

  static const Palette light = Palette(
    primary: Color(0xFF6599FF),
    primaryStrong: Color(0xFF2563EB),
    pageBg: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    softBg: Color(0xFFF4F8FF),
    headerBg: Color(0xFFD5E4FB),
    cardBg: Color(0xFFD5E4FB),
    cardAlt: Color(0xFFEFF6FF),
    border: Color(0xFFD7E3F4),
    textPrimary: Color(0xFF0F172A),
    textBody: Color(0xFF334155),
    textMuted: Color(0xFF64748B),
    textFaint: Color(0xFF94A3B8),
    danger: Color(0xFFE32528),
    success: Color(0xFF16A34A),
    warning: Color(0xFFF59E0B),
    navBg: Color(0xFF6599FF),
    disabledBg: Color(0xFFCBCBCB),
    track: Color(0xFFE2E8F0),
    shadow: Color(0x1A0F172A),
  );

  static const Palette dark = Palette(
    primary: Color(0xFF84ACFF),
    primaryStrong: Color(0xFF5B8DEF),
    pageBg: Color(0xFF0B1220),
    surface: Color(0xFF121B2E),
    softBg: Color(0xFF0E1726),
    headerBg: Color(0xFF131F36),
    cardBg: Color(0xFF17253E),
    cardAlt: Color(0xFF1E2E4A),
    border: Color(0xFF26375A),
    textPrimary: Color(0xFFE8EEF9),
    textBody: Color(0xFFC6D2E4),
    textMuted: Color(0xFF93A5C0),
    textFaint: Color(0xFF7186A5),
    danger: Color(0xFFF2555A),
    success: Color(0xFF34D399),
    warning: Color(0xFFFBBF24),
    navBg: Color(0xFF22407A),
    disabledBg: Color(0xFF2B3A55),
    track: Color(0xFF24334F),
    shadow: Color(0x66000000),
  );
}

extension PaletteOf on BuildContext {
  Palette get palette => Theme.of(this).brightness == Brightness.dark ? Palette.dark : Palette.light;
  TextTheme get txt => Theme.of(this).textTheme;
}

class AppTheme {
  static ThemeData get light => _build(Palette.light, Brightness.light);
  static ThemeData get dark => _build(Palette.dark, Brightness.dark);

  static ThemeData _build(Palette p, Brightness brightness) {
    final base = ThemeData(
      brightness: brightness,
      fontFamily: 'Poppins',
      scaffoldBackgroundColor: p.pageBg,
      splashFactory: InkSparkle.splashFactory,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: p.primary,
        onPrimary: Colors.white,
        secondary: p.primaryStrong,
        onSecondary: Colors.white,
        error: p.danger,
        onError: Colors.white,
        surface: p.surface,
        onSurface: p.textPrimary,
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        headlineLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: p.textPrimary, height: 1.3),
        headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: p.textPrimary, height: 1.3),
        titleLarge: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: p.textPrimary, height: 1.35),
        titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: p.textPrimary, height: 1.4),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: p.textBody, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: p.textBody, height: 1.5),
        bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: p.textMuted, height: 1.4),
        labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white),
      ),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      splashColor: p.primary.withValues(alpha: 0.08),
      highlightColor: p.primary.withValues(alpha: 0.04),
    );
  }
}
