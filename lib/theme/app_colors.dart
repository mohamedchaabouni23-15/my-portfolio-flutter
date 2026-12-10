import 'package:flutter/material.dart';

/// Palette "Nuit de Sfax". Une seule source pour les couleurs :
/// si on change une couleur ici, toute l'appli change.
class AppColors {
  // Fonds
  static const Color ink = Color(0xFF0B1120); // fond de l'écran
  static const Color dusk = Color(0xFF18233B); // fond des cartes
  static const Color line = Color(0xFF2A3656); // bordures fines
  // Textes
  static const Color parchment = Color(0xFFF4EDE1); // texte principal
  static const Color sand = Color(0xFFB9C0D2); // texte secondaire
  static const Color mist = Color(0xFF8C95AB); // texte discret
  static const Color danger = Color(0xFFFF6B6B); // suppression, erreurs

  // Couleur personnelle de chaque étudiant (Student.accentIndex = position).
  static const List<Color> accents = [
    Color(0xFFFFB547), // 0 Safran (Yessine)
    Color(0xFF5EE0B0), // 1 Menthe (Mohamed)
    Color(0xFFFF7A59), // 2 Harissa
    Color(0xFF5CB8FF), // 3 Sidi Bou Saïd
    Color(0xFFC79BFF), // 4 Figue
  ];

  // Nom de chaque couleur, dans le même ordre (affiché dans le choix de couleur).
  static const List<String> accentNames = [
    'Safran',
    'Menthe',
    'Harissa',
    'Sidi Bou Saïd',
    'Figue',
  ];
}
