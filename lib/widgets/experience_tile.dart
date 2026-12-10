import 'package:flutter/material.dart';
import '../models/experience.dart';
import '../theme/app_colors.dart';

/// Une expérience. La bordure gauche dessine la ligne de la frise.
class ExperienceTile extends StatelessWidget {
  final Experience experience;
  final Color color;
  final VoidCallback? onTap;

  const ExperienceTile({
    super.key,
    required this.experience,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.only(left: 18, bottom: 24),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: color, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            experience.period,
            style: TextStyle(
              fontFamily: 'JetBrainsMono',
              fontSize: 12,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            experience.role,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: AppColors.parchment,
            ),
          ),
          Text(
            experience.organization,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.sand,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            experience.description,
            style: const TextStyle(color: AppColors.sand),
          ),
          if (onTap != null)
            Align(
              alignment: Alignment.centerRight,
              child: Icon(Icons.edit_outlined, size: 18, color: color),
            ),
        ],
      ),
      ),
    );
  }
}
