import 'package:flutter/material.dart';

/// Une Map associe une CLÉ à une VALEUR.
/// Clé = ce qui est écrit dans le JSON ('languages')
/// Valeur = ce qu'on affiche ('Langages').
const Map<String, String> categoryLabels = {
  'languages': 'Langages',
  'web': 'Web & Backend',
  'mobileDesktop': 'Mobile & Desktop',
  'data': 'Données & Bases',
  'automation': 'IA & Automatisation',
  'tools': 'Outils & Méthodes',
};

/// Même principe pour l'icône de chaque catégorie.
const Map<String, IconData> categoryIcons = {
  'languages': Icons.code,
  'web': Icons.language,
  'mobileDesktop': Icons.devices,
  'data': Icons.storage,
  'automation': Icons.auto_awesome,
  'tools': Icons.handyman,
};
