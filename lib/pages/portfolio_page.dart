import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/portfolio_tab_bar.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_tab.dart';
import '../widgets/projects_tab.dart';
import '../widgets/skills_tab.dart';
import 'edit_profile_page.dart';
import 'github_page.dart';
import 'package:url_launcher/url_launcher.dart';

/// LE TEMPLATE : la même page pour les deux étudiants, aucune donnée en dur.
class PortfolioPage extends StatefulWidget {
  final Student student; // les données à afficher
  // Callback de HomePage, à appeler après chaque modification.
  final VoidCallback onChanged;

  const PortfolioPage({
    super.key,
    required this.student,
    required this.onChanged,
  });

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  @override
  Widget build(BuildContext context) {
    final student = widget.student; // "widget." = accès aux paramètres
    final accent = AppColors.accents[student.accentIndex];

    // Theme : tout ce qui est en dessous (boutons, champs, FAB, modals)
    // prend la couleur de l'étudiant.
    return Theme(
      data: AppTheme.build(accent),
      // DefaultTabController relie automatiquement TabBar et TabBarView.
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          extendBodyBehindAppBar: true,
          // Flèche retour automatique (= Navigator.pop)
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(
                icon: const Icon(Icons.terminal),
                onPressed: _openGithub,
              ),
            ],
          ),
          body: Column(
            children: [
              ProfileHeader(student: student),
              PortfolioTabBar(color: accent),
              Expanded(
                child: TabBarView(
                  children: [
                    ProfileTab(
                      student: student,
                      onEdit: _openProfileForm,
                      onGithub: _openGithub,
                      onLinkedin: _openLinkedin,
                      onUpdate: _update,
                    ),
                    SkillsTab(student: student, onUpdate: _update),
                    ProjectsTab(student: student, onUpdate: _update),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Appelée après CHAQUE modification (CRUD ou profil).
  /// Une seule méthode pour tout = pas de duplication.
  void _update(VoidCallback change, String message) {
    setState(change); // 1. modifier les données et rafraîchir l'écran
    widget.onChanged(); // 2. HomePage sauvegarde (persistance)
    _showMessage(message); // 3. informer l'utilisateur
  }

  /// Ouvre la page du profil et attend sa réponse (true = enregistré).
  Future<void> _openProfileForm() async {
    final saved = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(student: widget.student),
      ),
    );
    if (saved == true && mounted) _update(() {}, 'Profil modifié');
  }

  /// Ouvre les dépôts GitHub (API REST), seulement si l'identifiant existe.
  void _openGithub() {
    if (widget.student.githubLogin.isEmpty) {
      _showMessage(
        'Ajoute ton identifiant GitHub dans « Modifier le profil ».',
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GithubPage(student: widget.student),
      ),
    );
  }

  Future<void> _openLinkedin() async {
    final url = Uri.tryParse(widget.student.linkedinUrl);
    if (url == null ||
        !await launchUrl(url, mode: LaunchMode.externalApplication)) {
      _showMessage('Lien LinkedIn indisponible');
    }
  }

  /// Petit message en bas de l'écran.
  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}
