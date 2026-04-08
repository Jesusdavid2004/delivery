import 'package:flutter/material.dart';

/// Centraliza TODOS los colores. Los widgets nunca definen colores directamente.
class AppColors {
  AppColors._();

  // ── Primarios ─────────────────────────────────────────
  static const Color primary    = Color(0xFFEF2A39);
  static const Color lightRed   = Color(0xFFFF939B);
  static const Color pinkAccent = Color(0xFFFF2A9D);

  // ── Gradientes ────────────────────────────────────────
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [lightRed, primary],
  );
  static const RadialGradient profileGradient = RadialGradient(
    center: Alignment.center,
    colors: [pinkAccent, primary],
  );

  // ── Neutrales ─────────────────────────────────────────
  static const Color white           = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF8F8F8);
  static const Color primaryText     = Color(0xFF1E1E1E);
  static const Color secondaryText   = Color(0xFF777777);

  // ── Otros ─────────────────────────────────────────────
  static const Color darkButton   = Color(0xFF3A2D2D);
  static const Color starColor    = Color(0xFFFFC107);
  static const Color shadowColor  = Color(0x1A000000);
  static const Color dividerColor = Color(0xFFEEEEEE);
  static const Color cardBorder   = Color(0xFFF0F0F0);
  static const Color chipUnselected = Color(0xFFF5F5F5);
}