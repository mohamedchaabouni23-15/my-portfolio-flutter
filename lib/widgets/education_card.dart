import 'package:flutter/material.dart';
import '../models/education.dart';
import '../theme/app_colors.dart';
import 'small_label.dart';

/// Carte "Formation" : établissement + formation, diplôme, période.
class EducationCard extends StatelessWidget {
  final Education education;
  final Color color;
  final VoidCallback? onTap;

  const EducationCard({
    super.key,
    required this.education,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.dusk,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(Icons.school_outlined, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  education.establishment,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: AppColors.parchment,
                  ),
                ),
              ),
              if (onTap != null)
                Icon(Icons.edit_outlined, size: 18, color: color),
            ],
          ),
          const SizedBox(height: 8),
          _line('Formation', education.program),
          _line('Diplôme', education.diploma),
          _line('Période', education.period),
        ],
      ),
      ),
    );
  }

  // Une ligne "LIBELLÉ   valeur" (évite de répéter 3 fois le même code).
  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: SmallLabel(label),
          ), // largeur fixe = colonnes alignées
          Expanded(
            child: Text(value, style: const TextStyle(color: AppColors.sand)),
          ),
        ],
      ),
    );
  }
}
