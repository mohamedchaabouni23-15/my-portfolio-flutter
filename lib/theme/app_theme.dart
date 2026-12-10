import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Construit le thème de l'appli à partir d'UNE couleur d'accent.
/// Utilisé par main.dart (accueil) et par les pages d'un étudiant :
/// boutons, champs, FAB et switch prennent alors SA couleur tout seuls.
class AppTheme {
  static ThemeData build(Color accent) {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.ink,
      fontFamily: 'Manrope', // police par défaut de toute l'appli
      colorScheme: ColorScheme.dark(
        primary: accent, // boutons, champ sélectionné, FAB
        onPrimary: AppColors.ink, // texte posé sur la couleur d'accent
        secondary: accent,
        onSecondary: AppColors.ink,
        surface: AppColors.dusk, // fond des modals et des boîtes de dialogue
        onSurface: AppColors.parchment,
        error: AppColors.danger,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.ink,
        foregroundColor: AppColors.parchment,
      ),
      // Tous les champs de formulaire ont le même cadre arrondi.
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
