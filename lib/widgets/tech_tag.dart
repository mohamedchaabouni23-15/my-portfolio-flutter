import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Étiquette. Sans couleur : cadre gris. Avec couleur : fond teinté.
class TechTag extends StatelessWidget {
  final String label;
  final Color? color; // "?" = paramètre facultatif (peut être null)

  const TechTag(this.label, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color?.withValues(
          alpha: 0.14,
        ), // "?." : seulement si color n'est pas null
        borderRadius: BorderRadius.circular(8),
        border: color == null ? Border.all(color: AppColors.line) : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'JetBrainsMono',
          fontSize: 12,
          color: color ?? AppColors.sand,
        ),
      ),
    );
  }
}
