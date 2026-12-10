import 'package:flutter/material.dart';
import '../models/experience.dart';
import 'app_text_field.dart';
import 'form_buttons.dart';

/// Formulaire d'une expérience : ajout, modification et suppression.
class ExperienceForm extends StatefulWidget {
  final Experience? experience;
  final void Function(Experience experience) onSave;
  final VoidCallback? onDelete;

  const ExperienceForm({
    super.key,
    this.experience,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<ExperienceForm> createState() => _ExperienceFormState();
}

class _ExperienceFormState extends State<ExperienceForm> {
  final _formKey = GlobalKey<FormState>();
  late final _role = TextEditingController(text: widget.experience?.role ?? '');
  late final _organization = TextEditingController(
    text: widget.experience?.organization ?? '',
  );
  late final _period = TextEditingController(
    text: widget.experience?.period ?? '',
  );
  late final _description = TextEditingController(
    text: widget.experience?.description ?? '',
  );

  @override
  void dispose() {
    for (final controller in [_role, _organization, _period, _description]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context);
    widget.onSave(
      Experience(
        role: _role.text.trim(),
        organization: _organization.text.trim(),
        period: _period.text.trim(),
        description: _description.text.trim(),
      ),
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
            controller: _role,
            label: 'Poste ou rôle',
            icon: Icons.work_outline,
            isRequired: true,
          ),
          AppTextField(
            controller: _organization,
            label: 'Organisation',
            isRequired: true,
          ),
          AppTextField(controller: _period, label: 'Période', isRequired: true),
          AppTextField(
            controller: _description,
            label: 'Description',
            maxLines: 4,
            isRequired: true,
          ),
          FormButtons(onSave: _submit, onDelete: widget.onDelete),
        ],
      ),
    );
  }
}
