import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// "My Portfolio." : dégradé de la couleur de Yessine vers celle de Mohamed.
class HomeTitle extends StatelessWidget {
  final Color color1;
  final Color color2;

  const HomeTitle({super.key, required this.color1, required this.color2});

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(
      fontFamily: 'Fraunces',
      fontWeight: FontWeight.w700,
      fontSize: 56,
      height: 1.05,
      color: AppColors.parchment,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('My', style: titleStyle),
        // ShaderMask "peint" le texte avec un dégradé
        ShaderMask(
          shaderCallback: (bounds) =>
              LinearGradient(colors: [color1, color2]).createShader(bounds),
          child: Text(
            'Portfolio.',
            style: titleStyle.copyWith(
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
              color: Colors.white, // blanc = le dégradé s'affiche tel quel
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Deux parcours, une seule app.',
          style: TextStyle(fontSize: 16, color: AppColors.parchment),
        ),
        const Text(
          "Choisis un portfolio pour l'explorer.",
          style: TextStyle(fontSize: 16, color: AppColors.sand),
        ),
      ],
    );
  }
}
