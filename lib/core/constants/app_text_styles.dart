import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Empêche l'instanciation
  AppTextStyles._();

  // ─── TITRES ───────────────────────────────────────────

  // H1 — Grand titre (ex: nom de l'église, splash screen)
  static const TextStyle h1Light = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    height: 1.2,
  );

  static const TextStyle h1Dark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    height: 1.2,
  );

  // H2 — Titre de section (ex: "Sermons récents")
  static const TextStyle h2Light = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextPrimary,
    height: 1.3,
  );

  static const TextStyle h2Dark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTextPrimary,
    height: 1.3,
  );

  // H3 — Sous-titre (ex: titre d'une carte)
  static const TextStyle h3Light = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextPrimary,
    height: 1.4,
  );

  static const TextStyle h3Dark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTextPrimary,
    height: 1.4,
  );

  // ─── CORPS DE TEXTE ───────────────────────────────────

  // Body Large — texte principal (ex: contenu d'une annonce)
  static const TextStyle bodyLargeLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
    height: 1.6,
  );

  static const TextStyle bodyLargeDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
    height: 1.6,
  );

  // Body Medium — texte courant (ex: description d'un événement)
  static const TextStyle bodyMediumLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextSecondary,
    height: 1.6,
  );

  static const TextStyle bodyMediumDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextSecondary,
    height: 1.6,
  );

  // ─── TEXTES SPÉCIAUX ──────────────────────────────────

  // Verset biblique (ex: verset du jour)
  static const TextStyle verseLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 15,
    fontWeight: FontWeight.w300,
    color: AppColors.lightTextPrimary,
    height: 1.8,
    fontStyle: FontStyle.italic,
  );

  static const TextStyle verseDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 15,
    fontWeight: FontWeight.w300,
    color: AppColors.darkTextPrimary,
    height: 1.8,
    fontStyle: FontStyle.italic,
  );

  // Label bouton
  static const TextStyle buttonLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.lightBackground,
    height: 1.2,
  );

  static const TextStyle buttonDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.darkBackground,
    height: 1.2,
  );

  // ─── PETITS TEXTES ────────────────────────────────────

  // Caption — très petit texte (ex: date, heure, durée)
  static const TextStyle captionLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextHint,
    height: 1.4,
  );

  static const TextStyle captionDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextHint,
    height: 1.4,
  );

  // Label — petit texte accentué (ex: badge "En direct", tag)
  static const TextStyle labelLight = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextPrimary,
    height: 1.2,
    letterSpacing: 0.5,
  );

  static const TextStyle labelDark = TextStyle(
    fontFamily: 'Outfit',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTextPrimary,
    height: 1.2,
    letterSpacing: 0.5,
  );
}