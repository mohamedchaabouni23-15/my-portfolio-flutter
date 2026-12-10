import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../models/skill_categories.dart';
import 'app_text_field.dart';
import 'form_buttons.dart';

/// Formulaire d'une compétence : sert à l'AJOUT et à la MODIFICATION.
class SkillForm extends StatefulWidget {
  final Skill? skill; // null = ajout, sinon = modification
  final void Function(Skill skill) onSave; // reçoit la compétence remplie
  final VoidCallback? onDelete; // null en mode ajout

  const SkillForm({super.key, this.skill, required this.onSave, this.onDelete});

  @override
  State<SkillForm> createState() => _SkillFormState();
}

class _SkillFormState extends State<SkillForm> {
  final _formKey = GlobalKey<FormState>();
  // Pré-rempli en modification, vide en ajout.
  // "late" : créé au 1er usage, quand widget.skill est disponible.
  late final _nameController = TextEditingController(
    text: widget.skill?.name ?? '',
  );
  late String _category = widget.skill?.category ?? 'languages';

  @override
  void dispose() {
    _nameController.dispose(); // libère la mémoire du controller
    super.dispose();
  }

  /// Vérifie le formulaire, ferme le modal, puis donne la compétence au parent.
  void _submit() {
    if (!_formKey.currentState!.validate()) return; // champ invalide : stop
    Navigator.pop(context);
    widget.onSave(
      Skill(name: _nameController.text.trim(), category: _category),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _nameController,
            label: 'Nom',
            icon: Icons.code,
            isRequired: true,
          ),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Catégorie'),
            // Chaque entrée de la Map devient un choix de la liste
            items: categoryLabels.entries
                .map(
                  (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) setState(() => _category = value);
            },
          ),
          const SizedBox(height: 20),
          FormButtons(onSave: _submit, onDelete: widget.onDelete),
        ],
      ),
    );
  }
}
