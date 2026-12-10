import 'package:flutter/material.dart';

/// Un champ de formulaire, réutilisé par TOUS les formulaires.
/// isRequired = champ obligatoire ; validator = vérification en plus.
class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData? icon; // "?" : icône facultative
  final int maxLines;
  final bool isRequired;
  final TextInputType? keyboardType; // clavier numérique, e-mail...
  // Reçoit le texte, renvoie un message d'erreur, ou null si c'est bon.
  final String? Function(String text)? validator;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.maxLines = 1,
    this.isRequired = false,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon == null ? null : Icon(icon),
        ),
        // Appelé par _formKey.currentState!.validate()
        validator: (value) {
          final text = value?.trim() ?? '';
          if (isRequired && text.isEmpty) return 'Ce champ est obligatoire';
          if (validator != null) return validator!(text);
          return null; // null = pas d'erreur
        },
      ),
    );
  }
}
