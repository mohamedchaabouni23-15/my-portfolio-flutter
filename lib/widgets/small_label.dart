import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Petite étiquette en majuscules, police mono.
/// On l'écrit une fois, on la réutilise partout.
class SmallLabel extends StatelessWidget {
  final String text;

  const SmallLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontFamily: 'JetBrainsMono',
        fontSize: 11,
        letterSpacing: 1.2,
        color: AppColors.mist,
      ),
    );
  }
}
