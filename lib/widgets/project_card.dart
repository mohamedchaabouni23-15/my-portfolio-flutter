import 'package:flutter/material.dart';
import '../models/project.dart';
import '../theme/app_colors.dart';
import 'tech_tag.dart';
import 'tap_scale.dart';

/// Carte d'un projet : année, titre, description, technologies, lien.
class ProjectCard extends StatelessWidget {
  final Project project;
  final Color color;
  final VoidCallback onTap; // clic sur la carte : modifier ou supprimer

  const ProjectCard({
    super.key,
    required this.project,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // TapScale : clic + petite animation (voir tap_scale.dart)
    return TapScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.dusk,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TechTag('${project.year}', color: color),
                if (project.inProgress) const SizedBox(width: 8),
                if (project.inProgress)
                  const TechTag('EN COURS', color: AppColors.parchment),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.mist),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              project.title,
              style: const TextStyle(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                fontSize: 21,
                color: AppColors.parchment,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              project.description,
              style: const TextStyle(height: 1.5, color: AppColors.sand),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: project.technologies.map((t) => TechTag(t)).toList(),
            ),
            if (project.link.isNotEmpty) const SizedBox(height: 14),
            if (project.link.isNotEmpty)
              Row(
                children: [
                  Icon(Icons.link, size: 18, color: color),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(project.link, style: TextStyle(color: color)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
