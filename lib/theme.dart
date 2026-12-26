import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const clay = Color(0xFFD97757);

SystemUiOverlayStyle overlayFor(Brightness brightness) =>
    brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

TextStyle workSans(double size, [int weight = 400]) => TextStyle(
      fontFamily: 'WorkSans',
      fontSize: size,
      height: 1.4,
      fontWeight: FontWeight.values[weight ~/ 100 - 1],
      fontVariations: [FontVariation('wght', weight.toDouble())],
    );

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final ink = dark ? const Color(0xFFF2F0E9) : const Color(0xFF1F1E1B);
  final canvas = dark ? const Color(0xFF141413) : const Color(0xFFFAF9F5);
  final card = dark ? const Color(0xFF1F1F1E) : const Color(0xFFF0EEE6);
  return ThemeData(
    brightness: brightness,
    fontFamily: 'WorkSans',
    scaffoldBackgroundColor: canvas,
    splashFactory: NoSplash.splashFactory,
    appBarTheme: AppBarTheme(systemOverlayStyle: overlayFor(brightness)),
    drawerTheme: dark ? null : DrawerThemeData(backgroundColor: card),
    colorScheme: ColorScheme.fromSeed(seedColor: clay, brightness: brightness)
        .copyWith(
      primary: ink,
      onPrimary: canvas,
      surface: card,
      onSurface: ink,
      outlineVariant: ink.withValues(alpha: 0.08),
    ),
  );
}
