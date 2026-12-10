import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Contenu d'un modal (showModalBottomSheet) : un titre + un formulaire.
class FormSheet extends StatelessWidget {
  final String title;
  final Widget form;

  const FormSheet({super.key, required this.title, required this.form});

  /// Ouvre le modal. "static" : on l'appelle sans créer d'objet,
  /// comme AppTheme.build : FormSheet.show(context, 'Titre', formulaire).
  static void show(BuildContext context, String title, Widget form) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // le modal peut monter au-dessus du clavier
      builder: (modalContext) => FormSheet(title: title, form: form),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // viewInsets.bottom = hauteur du clavier : le formulaire reste visible
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      // Le formulaire peut défiler s'il est plus haut que l'écran
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Fraunces',
                fontSize: 21,
                fontWeight: FontWeight.w600,
                color: AppColors.parchment,
              ),
            ),
            const SizedBox(height: 16),
            form,
          ],
        ),
      ),
    );
  }
}
