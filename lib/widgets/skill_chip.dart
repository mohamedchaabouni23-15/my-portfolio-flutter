import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../theme/app_colors.dart';
import 'tap_scale.dart';

/// "• Flutter" dans un cadre arrondi, cliquable.
class SkillChip extends StatelessWidget {
  final Skill skill;
  final Color color;
  final VoidCallback onTap; // le parent décide quoi faire au clic

  const SkillChip({
    super.key,
    required this.skill,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // TapScale "entoure" le Container : clic + petite animation
    return TapScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.dusk,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              // le petit point de couleur
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              skill.name,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.parchment,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
