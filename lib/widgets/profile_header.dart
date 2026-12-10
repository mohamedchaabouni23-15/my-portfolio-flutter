import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'mosaic_background.dart';
import 'student_avatar.dart';

/// En-tête : dégradé + motif de la couleur de l'étudiant, photo, nom, titre, ville.
class ProfileHeader extends StatelessWidget {
  final Student student;

  const ProfileHeader({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [accent.withValues(alpha: 0.30), AppColors.ink],
        ),
      ),
      // Stack : le motif DERRIÈRE, le contenu DEVANT.
      child: Stack(
        children: [
          Positioned.fill(child: MosaicBackground(color: accent)),
          Padding(
            // 100 en haut : on laisse la place à la flèche retour de l'AppBar
            padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
            child: Row(
              children: [
                StudentAvatar(student: student, size: 92), // réutilisé !
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      Text(
                        student.title,
                        style: const TextStyle(color: AppColors.sand),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.place_outlined, size: 15, color: accent),
                          const SizedBox(width: 4),
                          Text(
                            student.city,
                            style: const TextStyle(
                              fontFamily: 'JetBrainsMono',
                              fontSize: 12,
                              color: AppColors.sand,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
