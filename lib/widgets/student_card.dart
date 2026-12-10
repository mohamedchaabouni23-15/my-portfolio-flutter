import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'stats_row.dart';
import 'student_avatar.dart';
import 'tap_scale.dart';

/// Carte d'un étudiant sur l'accueil.
/// Elle ne sait pas où aller : le parent lui donne onTap (callback).
class StudentCard extends StatelessWidget {
  final Student student;
  final int number; // 1 ou 2 -> affiché "01", "02"
  final VoidCallback onTap; // VoidCallback = fonction sans paramètre

  const StudentCard({
    super.key,
    required this.student,
    required this.number,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];

    // TapScale : toute la carte est cliquable, avec une petite animation
    return TapScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: accent.withValues(alpha: 0.35)),
          // Lueur de la couleur de l'étudiant en haut à gauche
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [accent.withValues(alpha: 0.20), AppColors.dusk],
            stops: const [0, 0.65],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StudentAvatar(student: student),
                const Spacer(),
                Text(
                  '0$number',
                  style: TextStyle(
                    fontFamily: 'Fraunces',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500,
                    fontSize: 44,
                    color: accent.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              student.fullName,
              style: const TextStyle(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                fontSize: 26,
                color: AppColors.parchment,
              ),
            ),
            const SizedBox(height: 4),
            Text(student.title, style: const TextStyle(color: AppColors.sand)),
            const SizedBox(height: 20),
            StatsRow(student: student),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Explorer le portfolio de ${student.firstName}',
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: accent,
                  child: const Icon(Icons.arrow_forward, color: AppColors.ink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
