import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../models/skill_categories.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'form_sheet.dart';
import 'section_title.dart';
import 'skill_chip.dart';
import 'skill_form.dart';

/// Onglet "Compétences" : une section par catégorie + CRUD des compétences.
class SkillsTab extends StatelessWidget {
  final Student student;
  // Callback vers PortfolioPage : "fais cette modification, puis affiche ce message".
  final void Function(VoidCallback change, String message) onUpdate;

  const SkillsTab({super.key, required this.student, required this.onUpdate});

  /// Ouvre le formulaire : ajout si skill est null, sinon modification.
  void _openForm(BuildContext context, [Skill? skill]) {
    final skills = student.skills;
    FormSheet.show(
      context,
      skill == null ? 'Nouvelle compétence' : 'Modifier la compétence',
      SkillForm(
        skill: skill,
        onSave: (newSkill) {
          if (skill == null) {
            onUpdate(
              () => skills.add(newSkill),
              'Compétence ajoutée',
            ); // CREATE
          } else {
            // UPDATE : la nouvelle compétence prend la place de l'ancienne
            onUpdate(
              () => skills[skills.indexOf(skill)] = newSkill,
              'Compétence modifiée',
            );
          }
        },
        // Pas de bouton Supprimer en mode ajout
        onDelete: skill == null
            ? null
            : () =>
                  onUpdate(() => skills.remove(skill), 'Compétence supprimée'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];

    // On garde seulement les catégories qui ont au moins une compétence.
    final categories = categoryLabels.keys
        .where((c) => student.skills.any((s) => s.category == c))
        .toList();

    // Un Scaffold par onglet : chaque onglet a SON bouton flottant.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context), // couleurs : thème de l'étudiant
        icon: const Icon(Icons.add),
        label: const Text('Compétence'),
      ),
      body: student.skills.isEmpty
          ? const Center(child: Text('Aucune compétence pour le moment.'))
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              children: [
                Text(
                  '${student.skills.length} compétences · ${categories.length} domaines',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: AppColors.parchment,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Touche une compétence pour la modifier ou la supprimer.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.mist),
                ),
                Column(
                  children: categories
                      .map((c) => _buildCategory(context, c, accent))
                      .toList(),
                ),
              ],
            ),
    );
  }

  /// Une section : titre + nombre + pastilles de la catégorie.
  Widget _buildCategory(BuildContext context, String category, Color accent) {
    final skills = student.skills.where((s) => s.category == category).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: SectionTitle(
                title: categoryLabels[category] ?? category,
                icon: categoryIcons[category] ?? Icons.code,
                color: accent,
              ),
            ),
            Text(
              '${skills.length}',
              style: const TextStyle(
                fontFamily: 'JetBrainsMono',
                color: AppColors.sand,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skills
              .map(
                (s) => SkillChip(
                  skill: s,
                  color: accent,
                  onTap: () => _openForm(context, s),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
