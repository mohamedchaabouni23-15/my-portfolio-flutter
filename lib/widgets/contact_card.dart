import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'info_tile.dart';

/// Carte des coordonnées. "if" dans une liste : la ligne n'est
/// ajoutée que si l'information existe.
class ContactCard extends StatelessWidget {
  final Student student;
  final Color color;
  final VoidCallback onGithub; // clic sur la ligne GitHub
  final VoidCallback onLinkedin;

  const ContactCard({
    super.key,
    required this.student,
    required this.color,
    required this.onGithub,
    required this.onLinkedin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.dusk,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          InfoTile(
            icon: Icons.mail_outline,
            label: 'E-mail',
            value: student.email,
            color: color,
          ),
          InfoTile(
            icon: Icons.phone_outlined,
            label: 'Téléphone',
            value: student.phone,
            color: color,
          ),
          InfoTile(
            icon: Icons.place_outlined,
            label: 'Ville',
            value: student.city,
            color: color,
          ),
          if (student.linkedinUrl.isNotEmpty)
            InfoTile(
              icon: Icons.work_outline,
              label: 'LinkedIn',
              value: student.linkedinUrl,
              color: color,
              onTap: onLinkedin,
            ),
          if (student.githubLogin.isNotEmpty)
            InfoTile(
              icon: Icons.terminal,
              label: 'GitHub',
              value: '@${student.githubLogin}',
              color: color,
              onTap: onGithub, // ouvre la page des dépôts (API REST)
            ),
        ],
      ),
    );
  }
}
