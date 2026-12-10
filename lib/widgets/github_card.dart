import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'tap_scale.dart';

/// Carte "Mes dépôts GitHub" en haut du profil.
/// Elle ne sait pas où aller : le parent lui donne onTap (callback).
class GithubCard extends StatelessWidget {
  final Color color;
  final VoidCallback onTap;

  const GithubCard({super.key, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // TapScale : clic + petite animation (voir tap_scale.dart)
    return TapScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color,
              child: const Icon(Icons.terminal, color: AppColors.ink),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mes dépôts GitHub',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: AppColors.parchment,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "En direct via l'API REST de GitHub",
                    style: TextStyle(fontSize: 13, color: AppColors.sand),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward, color: color),
          ],
        ),
      ),
    );
  }
}
