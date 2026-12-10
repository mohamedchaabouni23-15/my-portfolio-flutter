import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // launchUrl
import '../models/github_repo.dart';
import '../theme/app_colors.dart';
import 'tap_scale.dart';

/// Carte d'un dépôt GitHub : nom, description, langage, étoiles, forks.
/// Un clic ouvre le dépôt sur github.com.
class RepoCard extends StatelessWidget {
  final GithubRepo repo;
  final Color color;

  const RepoCard({super.key, required this.repo, required this.color});

  /// Ouvre le lien du dépôt dans le navigateur (ou l'app GitHub).
  Future<void> _openRepo(BuildContext context) async {
    final opened = await launchUrl(
      Uri.parse(repo.url),
      mode: LaunchMode.externalApplication, // hors de notre app
    );
    // launchUrl renvoie false si aucun navigateur ne peut l'ouvrir.
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'ouvrir le lien")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return TapScale(
      onTap: () => _openRepo(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.dusk,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.book_outlined,
                  size: 20,
                  color: AppColors.sand,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    repo.name,
                    overflow: TextOverflow.ellipsis, // nom trop long -> "..."
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: AppColors.parchment,
                    ),
                  ),
                ),
                // Flèche = lien qui sort de l'app
                Icon(Icons.north_east, size: 18, color: color),
              ],
            ),
            if (repo.description.isNotEmpty) const SizedBox(height: 8),
            if (repo.description.isNotEmpty)
              Text(
                repo.description,
                style: const TextStyle(height: 1.4, color: AppColors.sand),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (repo.language.isNotEmpty)
                  _info(Icons.circle, repo.language, color),
                _info(Icons.star_border, '${repo.stars}', AppColors.sand),
                _info(Icons.call_split, '${repo.forks}', AppColors.sand),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Une petite info "icône + texte" (évite de répéter 3 fois le même code).
  Widget _info(IconData icon, String text, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Row(
        children: [
          Icon(icon, size: 14, color: iconColor),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(color: AppColors.sand)),
        ],
      ),
    );
  }
}
