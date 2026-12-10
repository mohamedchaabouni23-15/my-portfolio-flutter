import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Boîte de confirmation réutilisable (suppression, réinitialisation).
/// Elle renvoie true (confirmer) ou false (annuler) avec Navigator.pop.
class ConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel; // texte du bouton rouge

  const ConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Annuler'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(
            confirmLabel,
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
      ],
    );
  }
}
