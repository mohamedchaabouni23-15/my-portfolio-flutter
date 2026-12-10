import 'package:flutter/material.dart';
import '../models/github_repo.dart';
import '../models/student.dart';
import '../services/github_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/repo_card.dart';

/// Dépôts GitHub de l'étudiant, chargés en direct depuis l'API REST.
class GithubPage extends StatefulWidget {
  final Student student;

  const GithubPage({super.key, required this.student});

  @override
  State<GithubPage> createState() => _GithubPageState();
}

class _GithubPageState extends State<GithubPage> {
  final GithubService _service = GithubService();
  late Future<List<GithubRepo>> _repos;

  @override
  void initState() {
    super.initState();
    // Créé UNE fois ici, pas dans build() : sinon chaque setState
    // relancerait l'appel réseau.
    _repos = _service.getRepos(widget.student.githubLogin);
  }

  /// Bouton Réessayer : un nouveau Future -> le FutureBuilder recommence.
  void _reload() {
    setState(() {
      _repos = _service.getRepos(widget.student.githubLogin);
    });
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[widget.student.accentIndex];

    return Theme(
      data: AppTheme.build(accent), // boutons à la couleur de l'étudiant
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Dépôts GitHub',
            style: TextStyle(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
          ],
        ),
        body: FutureBuilder<List<GithubRepo>>(
          future: _repos,
          builder: (context, snapshot) {
            // État 1 : chargement
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            // État 2 : erreur (pas d'Internet, identifiant inconnu...)
            if (snapshot.hasError) {
              return _buildError();
            }
            // État 3 : données reçues
            final repos = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: repos.length + 1, // +1 : l'en-tête en position 0
              itemBuilder: (context, index) {
                if (index == 0) return _buildHeader(repos);
                return RepoCard(repo: repos[index - 1], color: accent);
              },
            );
          },
        ),
      ),
    );
  }

  /// "@login" + nombre de dépôts et total des étoiles.
  Widget _buildHeader(List<GithubRepo> repos) {
    int stars = 0;
    for (final repo in repos) {
      stars += repo.stars;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '@${widget.student.githubLogin}',
            style: const TextStyle(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w700,
              fontSize: 28,
              color: AppColors.parchment,
            ),
          ),
          Text(
            '${repos.length} dépôts publics · $stars étoiles',
            style: const TextStyle(color: AppColors.sand),
          ),
        ],
      ),
    );
  }

  /// Message d'erreur + bouton Réessayer.
  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 56, color: AppColors.danger),
            const SizedBox(height: 16),
            const Text(
              'Impossible de charger les dépôts',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w700,
                fontSize: 21,
                color: AppColors.parchment,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Vérifie ta connexion Internet ou l'identifiant GitHub, puis réessaie.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.sand),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}
