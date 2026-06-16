import 'package:flutter/material.dart';

class AppColors {
  // Empêche l'instanciation de cette classe
  AppColors._();

  // ─── MODE CLAIR ───────────────────────────────────────

  // Fonds
  static const Color lightBackground = Color(0xFFF5EDD8);
  static const Color lightSurface = Color(0xFFEAD8BB);

  // Couleurs principales
  static const Color lightPrimary = Color(0xFFD4831A);
  static const Color lightSecondary = Color(0xFF5C3317);
  static const Color lightAccent = Color(0xFFA63228);

  // Textes
  static const Color lightTextPrimary = Color(0xFF150D05);
  static const Color lightTextSecondary = Color(0xFF5C3317);
  static const Color lightTextHint = Color(0xFF9C7B5E);

  // ─── MODE SOMBRE ──────────────────────────────────────

  // Fonds
  static const Color darkBackground = Color(0xFF150D05);
  static const Color darkSurface = Color(0xFF251508);

  // Couleurs principales
  static const Color darkPrimary = Color(0xFFD4831A);
  static const Color darkSecondary = Color(0xFF5C3317);
  static const Color darkAccent = Color(0xFFA63228);

  // Textes
  static const Color darkTextPrimary = Color(0xFFF5EDD8);
  static const Color darkTextSecondary = Color(0xFFD4C9B0);
  static const Color darkTextHint = Color(0xFF9C7B5E);

  // ─── COULEURS COMMUNES ────────────────────────────────

  // Statuts
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFA63228);
  static const Color warning = Color(0xFFD4831A);
  static const Color info = Color(0xFF5C8FA6);

  // Live
  static const Color liveRed = Color(0xFFE53935);

  // Transparent
  static const Color transparent = Colors.transparent;
}