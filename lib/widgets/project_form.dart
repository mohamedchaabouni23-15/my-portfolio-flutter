import 'package:flutter/material.dart';
import '../models/project.dart';
import 'app_text_field.dart';
import 'form_buttons.dart';

/// Formulaire d'un projet : sert à l'AJOUT et à la MODIFICATION.
/// Même principe que SkillForm.
class ProjectForm extends StatefulWidget {
  final Project? project; // null = ajout, sinon = modification
  final void Function(Project project) onSave; // reçoit le projet rempli
  final VoidCallback? onDelete; // null en mode ajout

  const ProjectForm({
    super.key,
    this.project,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends State<ProjectForm> {
  final _formKey = GlobalKey<FormState>();
  // Pré-remplis en modification, vides en ajout (widget.project est null).
  // "late" : créés au 1er usage, quand widget.project est disponible.
  late final _titleController = TextEditingController(
    text: widget.project?.title ?? '',
  );
  late final _descriptionController = TextEditingController(
    text: widget.project?.description ?? '',
  );
  // La liste devient un texte : ['Dart', 'Flutter'] -> "Dart, Flutter"
  late final _techController = TextEditingController(
    text: widget.project?.technologies.join(', ') ?? '',
  );
  late final _yearController = TextEditingController(
    text: '${widget.project?.year ?? DateTime.now().year}',
  );
  late final _linkController = TextEditingController(
    text: widget.project?.link ?? '',
  );
  late bool _inProgress = widget.project?.inProgress ?? false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _techController.dispose();
    _yearController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  /// Vérifie le formulaire, ferme le modal, puis donne le projet au parent.
  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // "Dart, Flutter," -> ['Dart', 'Flutter'] : découper, nettoyer, retirer les vides
    final technologies = _techController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    Navigator.pop(context);
    widget.onSave(
      Project(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        technologies: technologies,
        year: int.parse(_yearController.text.trim()), // déjà vérifié
        link: _linkController.text.trim(),
        inProgress: _inProgress,
      ),
    );
  }

  /// L'année doit être un nombre entre 2000 et 2100.
  String? _checkYear(String text) {
    final year = int.tryParse(text); // null si ce n'est pas un nombre
    if (year == null || year < 2000 || year > 2100) return 'Année invalide';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _titleController,
            label: 'Titre',
            isRequired: true,
          ),
          AppTextField(
            controller: _descriptionController,
            label: 'Description',
            maxLines: 3,
            isRequired: true,
          ),
          AppTextField(
            controller: _techController,
            label: 'Technologies (séparées par des virgules)',
          ),
          AppTextField(
            controller: _yearController,
            label: 'Année',
            keyboardType: TextInputType.number,
            validator: _checkYear,
          ),
          AppTextField(controller: _linkController, label: 'Lien (facultatif)'),
          SwitchListTile(
            title: const Text('En cours'),
            contentPadding: EdgeInsets.zero,
            value: _inProgress,
            onChanged: (value) => setState(() => _inProgress = value),
          ),
          FormButtons(onSave: _submit, onDelete: widget.onDelete),
        ],
      ),
    );
  }
}
