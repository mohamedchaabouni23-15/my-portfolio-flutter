import 'package:flutter/material.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import 'contact_card.dart';
import 'education_card.dart';
import 'education_form.dart';
import 'experience_form.dart';
import 'experience_tile.dart';
import 'form_sheet.dart';
import 'github_card.dart';
import 'section_title.dart';
import 'stats_row.dart';

/// Onglet Profil : coordonnées, formations et parcours.
class ProfileTab extends StatelessWidget {
  final Student student;
  final VoidCallback onEdit;
  final VoidCallback onGithub;
  final VoidCallback onLinkedin;
  final void Function(VoidCallback change, String message) onUpdate;

  const ProfileTab({
    super.key,
    required this.student,
    required this.onEdit,
    required this.onGithub,
    required this.onLinkedin,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[student.accentIndex];
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onEdit,
        icon: const Icon(Icons.edit),
        label: const Text('Modifier le profil'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          GithubCard(color: accent, onTap: onGithub),
          const SizedBox(height: 28),
          StatsRow(student: student),
          const SizedBox(height: 32),
          SectionTitle(title: 'À propos', icon: Icons.person_outline, color: accent),
          const SizedBox(height: 12),
          Text(student.bio, style: const TextStyle(fontSize: 16, height: 1.55, color: AppColors.parchment)),
          const SizedBox(height: 32),
          SectionTitle(title: 'Coordonnées', icon: Icons.alternate_email, color: accent),
          const SizedBox(height: 14),
          ContactCard(student: student, color: accent, onGithub: onGithub, onLinkedin: onLinkedin),
          const SizedBox(height: 32),
          SectionTitle(title: 'Formation', icon: Icons.school_outlined, color: accent),
          const SizedBox(height: 14),
          ...student.educations.map((education) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: EducationCard(education: education, color: accent, onTap: () => _openEducationForm(context, education)),
              )),
          _addButton(label: 'Formation', onPressed: () => _openEducationForm(context)),
          const SizedBox(height: 32),
          SectionTitle(title: 'Parcours', icon: Icons.timeline, color: accent),
          const SizedBox(height: 18),
          Column(children: student.experiences.map((experience) => ExperienceTile(
                experience: experience,
                color: accent,
                onTap: () => _openExperienceForm(context, experience),
              )).toList()),
          _addButton(label: 'Expérience', onPressed: () => _openExperienceForm(context)),
        ],
      ),
    );
  }

  void _openEducationForm(BuildContext context, [Education? education]) {
    FormSheet.show(context, education == null ? 'Nouvelle formation' : 'Modifier la formation', EducationForm(
      education: education,
      onSave: (newEducation) => onUpdate(
        () => education == null ? student.educations.add(newEducation) : student.educations[student.educations.indexOf(education)] = newEducation,
        education == null ? 'Formation ajoutée' : 'Formation modifiée',
      ),
      onDelete: education == null ? null : () => onUpdate(() => student.educations.remove(education), 'Formation supprimée'),
    ));
  }

  void _openExperienceForm(BuildContext context, [Experience? experience]) {
    FormSheet.show(context, experience == null ? 'Nouvelle expérience' : 'Modifier l’expérience', ExperienceForm(
      experience: experience,
      onSave: (newExperience) => onUpdate(
        () => experience == null ? student.experiences.add(newExperience) : student.experiences[student.experiences.indexOf(experience)] = newExperience,
        experience == null ? 'Expérience ajoutée' : 'Expérience modifiée',
      ),
      onDelete: experience == null ? null : () => onUpdate(() => student.experiences.remove(experience), 'Expérience supprimée'),
    ));
  }

  Widget _addButton({required String label, required VoidCallback onPressed}) {
    return Align(alignment: Alignment.centerLeft, child: OutlinedButton.icon(onPressed: onPressed, icon: const Icon(Icons.add), label: Text('Ajouter $label')));
  }
}
