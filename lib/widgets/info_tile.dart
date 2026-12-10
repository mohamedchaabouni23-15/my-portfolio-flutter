import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'small_label.dart';

/// Une information : icône + petit libellé + valeur.
/// Si onTap est donné, la ligne est cliquable (flèche à droite).
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback? onTap; // facultatif

  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.ink,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              // un texte long passe à la ligne au lieu de déborder
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SmallLabel(label), // réutilisé !
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.parchment,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null) Icon(Icons.north_east, size: 18, color: color),
          ],
        ),
      ),
    );
  }
}
