import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class AntigravityTheme {
  AntigravityTheme._();

  // OLED Black Base
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF111111);
  static const Color onBackground = Color(0xFFFFFFFF);
  
  // Minimalist accent
  static const Color accent = Color(0xFFE0E0E0);

  // Spring Physics Parameters (High Stiffness, Low Damping for snappy/bouncy feel)
  static const SpringDescription defaultSpring = SpringDescription(
    mass: 1.0,
    stiffness: 400.0,
    damping: 20.0,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: background,
    colorScheme: const ColorScheme.dark(
      surface: surface,
      onSurface: onBackground,
      primary: accent,
    ),
    canvasColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: onBackground, size: 20),
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        color: onBackground,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.5,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontFamily: 'Inter', color: onBackground, fontSize: 16, fontWeight: FontWeight.w300),
      bodyMedium: TextStyle(fontFamily: 'Inter', color: onBackground, fontSize: 14, fontWeight: FontWeight.w300),
      titleLarge: TextStyle(fontFamily: 'Inter', color: onBackground, fontSize: 24, fontWeight: FontWeight.w200, letterSpacing: -1.0),
    ),
    iconTheme: const IconThemeData(
      color: onBackground,
      size: 24,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}

/// A minimalist background painter for the "Zero-Gravity" feel.
/// Uses 1px strokes to draw subtle constellations / connections.
class AntigravityBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Fill with OLED Black
    final paint = Paint()..color = AntigravityTheme.background;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw Minimalist Accent Elements (e.g. 1px subtle lines)
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Example: A subtle diagonal line to break the void slightly
    canvas.drawLine(
      Offset(size.width * 0.2, 0),
      Offset(size.width, size.height * 0.8),
      linePaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.4),
      Offset(size.width * 0.6, size.height),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
