import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';

/// "35 compétences | 6 projets | 4 expériences"
/// Les chiffres viennent de .length : ils changent tout seuls avec le CRUD.
class StatsRow extends StatelessWidget {
  final Student student;

  const StatsRow({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _stat(student.skills.length, 'compétences'),
        _separator(),
        _stat(student.projects.length, 'projets'),
        _separator(),
        _stat(student.experiences.length, 'expériences'),
      ],
    );
  }

  // Méthode qui évite de répéter 3 fois le même code (comme _roomTile, Atelier 6).
  Widget _stat(int value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$value',
            style: const TextStyle(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w700,
              fontSize: 24,
              color: AppColors.parchment,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'JetBrainsMono',
              fontSize: 11,
              letterSpacing: 1.2,
              color: AppColors.mist,
            ),
          ),
        ],
      ),
    );
  }

  // Petit trait vertical entre deux chiffres.
  Widget _separator() {
    return Container(
      width: 1,
      height: 32,
      margin: const EdgeInsets.only(right: 14),
      color: AppColors.line,
    );
  }
}
