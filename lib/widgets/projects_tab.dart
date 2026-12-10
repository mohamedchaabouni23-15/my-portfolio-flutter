import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'form_sheet.dart';
import 'project_card.dart';
import 'project_form.dart';

/// Onglet "Projets" : une carte par projet + CRUD des projets.
/// Même principe que SkillsTab.
class ProjectsTab extends StatelessWidget {
  final Student student;
  // Callback vers PortfolioPage : "fais cette modification, puis affiche ce message".
  final void Function(VoidCallback change, String message) onUpdate;

  const ProjectsTab({super.key, required this.student, required this.onUpdate});

  /// Ouvre le formulaire : ajout si project est null, sinon modification.
  void _openForm(BuildContext context, [Project? project]) {
    final projects = student.projects;
    FormSheet.show(
      context,
      project == null ? 'Nouveau projet' : 'Modifier le projet',
      ProjectForm(
        project: project,
        onSave: (newProject) {
          if (project == null) {
            onUpdate(() => projects.add(newProject), 'Projet ajouté'); // CREATE
          } else {
            // UPDATE : le nouveau projet prend la place de l'ancien
            onUpdate(
              () => projects[projects.indexOf(project)] = newProject,
              'Projet modifié',
            );
          }
        },
        // Pas de bouton Supprimer en mode ajout
        onDelete: project == null
            ? null
            : () => onUpdate(() => projects.remove(project), 'Projet supprimé'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];

    // Un Scaffold par onglet : chaque onglet a SON bouton flottant.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Projet'),
      ),
      body: student.projects.isEmpty
          ? const Center(child: Text('Aucun projet pour le moment.'))
          // ListView.builder : construit les cartes à la demande (cours, page 70)
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              itemCount: student.projects.length,
              itemBuilder: (context, index) {
                final project = student.projects[index];
                return ProjectCard(
                  project: project,
                  color: accent,
                  onTap: () => _openForm(context, project),
                );
              },
            ),
    );
  }
}
