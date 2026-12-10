import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'confirm_dialog.dart';

/// Boutons en bas des formulaires : "Enregistrer" et, en modification,
/// "Supprimer". Écrits une fois, réutilisés par tous les formulaires.
class FormButtons extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback? onDelete; // null = pas de bouton Supprimer (ajout)

  const FormButtons({super.key, required this.onSave, this.onDelete});

  /// Supprimer : confirmation d'abord, puis on ferme le modal, puis onDelete.
  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog(
      context: context,
      builder: (dialogContext) => const ConfirmDialog(
        title: 'Confirmer la suppression',
        message: 'Cet élément sera supprimé définitivement.',
        confirmLabel: 'Supprimer',
      ),
    );
    // null (clic à côté) ou false (Annuler) = on ne supprime pas.
    // context.mounted : le modal existe-t-il encore après l'attente ?
    if (confirmed != true || !context.mounted) return;
    Navigator.pop(context); // ferme le modal
    onDelete!(); // "!" : on sait ici qu'il n'est pas null
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        FilledButton(
          onPressed: onSave,
          style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
          child: const Text('Enregistrer'),
        ),
        if (onDelete != null)
          TextButton(
            onPressed: () => _confirmDelete(context),
            child: const Text(
              'Supprimer',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
      ],
    );
  }
}
