import 'package:flutter/material.dart';
import '../models/education.dart';
import 'app_text_field.dart';
import 'form_buttons.dart';

/// Formulaire d'une formation : ajout, modification et suppression.
class EducationForm extends StatefulWidget {
  final Education? education;
  final void Function(Education education) onSave;
  final VoidCallback? onDelete;

  const EducationForm({
    super.key,
    this.education,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<EducationForm> createState() => _EducationFormState();
}

class _EducationFormState extends State<EducationForm> {
  final _formKey = GlobalKey<FormState>();
  late final _establishment = TextEditingController(
    text: widget.education?.establishment ?? '',
  );
  late final _program = TextEditingController(
    text: widget.education?.program ?? '',
  );
  late final _diploma = TextEditingController(
    text: widget.education?.diploma ?? '',
  );
  late final _period = TextEditingController(
    text: widget.education?.period ?? '',
  );

  @override
  void dispose() {
    for (final controller in [_establishment, _program, _diploma, _period]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context);
    widget.onSave(
      Education(
        establishment: _establishment.text.trim(),
        program: _program.text.trim(),
        diploma: _diploma.text.trim(),
        period: _period.text.trim(),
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
            controller: _establishment,
            label: 'Établissement',
            icon: Icons.school_outlined,
            isRequired: true,
          ),
          AppTextField(
            controller: _program,
            label: 'Formation',
            isRequired: true,
          ),
          AppTextField(
            controller: _diploma,
            label: 'Diplôme',
            isRequired: true,
          ),
          AppTextField(
            controller: _period,
            label: 'Période',
            isRequired: true,
          ),
          FormButtons(onSave: _submit, onDelete: widget.onDelete),
        ],
      ),
    );
  }
}
