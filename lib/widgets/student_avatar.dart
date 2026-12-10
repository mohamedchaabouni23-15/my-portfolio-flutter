import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';

/// Photo de l'étudiant, ou ses initiales s'il n'a pas de photo.
class StudentAvatar extends StatelessWidget {
  final Student student;
  final double size;

  const StudentAvatar({super.key, required this.student, this.size = 72});

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];
    final hasPhoto = student.photoAsset.isNotEmpty;

    // Hero : la photo "vole" de l'accueil vers le portfolio (même tag).
    return Hero(
      tag: student.id,
      child: Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(3), // espace entre l'anneau et la photo
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: accent, width: 2), // l'anneau
        ),
        child: CircleAvatar(
          radius: size / 2,
          backgroundColor: accent,
          // Photo seulement si elle existe
          backgroundImage: hasPhoto ? AssetImage(student.photoAsset) : null,
          // Sinon, les initiales
          child: hasPhoto
              ? null
              : Text(
                  student.initials,
                  style: TextStyle(
                    fontFamily: 'Fraunces',
                    fontWeight: FontWeight.w700,
                    fontSize: size * 0.32,
                    color: AppColors.ink,
                  ),
                ),
        ),
      ),
    );
  }
}
