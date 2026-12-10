import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/accent_picker.dart';
import '../widgets/app_text_field.dart';
import '../widgets/form_buttons.dart';
import '../widgets/section_title.dart';
import '../widgets/small_label.dart';

/// Page "Modifier le profil" : couleur, identité et coordonnées.
/// Elle modifie l'objet Student reçu puis renvoie true avec Navigator.pop.
class EditProfilePage extends StatefulWidget {
  final Student student;

  const EditProfilePage({super.key, required this.student});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  // Un controller par champ, pré-rempli avec la valeur actuelle.
  // "late" : créé au 1er usage, quand widget.student est disponible.
  late final _name = TextEditingController(text: widget.student.fullName);
  late final _title = TextEditingController(text: widget.student.title);
  late final _bio = TextEditingController(text: widget.student.bio);
  late final _email = TextEditingController(text: widget.student.email);
  late final _phone = TextEditingController(text: widget.student.phone);
  late final _city = TextEditingController(text: widget.student.city);
  late final _github = TextEditingController(text: widget.student.githubLogin);
  late final _linkedin = TextEditingController(text: widget.student.linkedinUrl);
  late int _accentIndex = widget.student.accentIndex;

  @override
  void dispose() {
    for (final c in [_name, _title, _bio, _email, _phone, _city, _github, _linkedin]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Vérifie, recopie les champs dans l'objet Student, puis revient.
  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final s = widget.student; // le MÊME objet que dans HomePage
    s.fullName = _name.text.trim();
    s.title = _title.text.trim();
    s.bio = _bio.text.trim();
    s.email = _email.text.trim();
    s.phone = _phone.text.trim();
    s.city = _city.text.trim();
    s.githubLogin = _github.text.trim();
    s.linkedinUrl = _linkedin.text.trim();
    s.accentIndex = _accentIndex;
    Navigator.pop(context, true); // true = "enregistré"
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accents[_accentIndex];

    // Aperçu en direct : la page prend la couleur choisie.
    return Theme(
      data: AppTheme.build(accent),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Modifier le profil',
            style: TextStyle(
              fontFamily: 'Fraunces',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              SmallLabel('Portfolio de ${widget.student.firstName}'),
              const SizedBox(height: 20),
              _section('Couleur du portfolio', Icons.palette_outlined, accent),
              AccentPicker(
                selected: _accentIndex,
                onChanged: (index) => setState(() => _accentIndex = index),
              ),
              const SizedBox(height: 28),
              _section('Identité', Icons.person_outline, accent),
              AppTextField(
                controller: _name,
                label: 'Nom complet',
                icon: Icons.badge_outlined,
                isRequired: true,
              ),
              AppTextField(
                controller: _title,
                label: 'Titre',
                icon: Icons.work_outline,
                isRequired: true,
              ),
              AppTextField(
                controller: _bio,
                label: 'À propos',
                icon: Icons.notes,
                maxLines: 5,
                isRequired: true,
              ),
              const SizedBox(height: 14),
              _section('Coordonnées', Icons.alternate_email, accent),
              AppTextField(
                controller: _email,
                label: 'E-mail',
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                validator: (text) =>
                    text.contains('@') ? null : 'E-mail invalide',
              ),
              AppTextField(
                controller: _phone,
                label: 'Téléphone',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              AppTextField(
                controller: _city,
                label: 'Ville',
                icon: Icons.place_outlined,
              ),
              AppTextField(
                controller: _github,
                label: 'Identifiant GitHub',
                icon: Icons.terminal,
              ),
              AppTextField(
                controller: _linkedin,
                label: 'Lien LinkedIn',
                icon: Icons.work_outline,
              ),
              FormButtons(onSave: _submit),
            ],
          ),
        ),
      ),
    );
  }

  /// Titre de section + espace dessous (évite de répéter 3 fois).
  Widget _section(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SectionTitle(title: title, icon: icon, color: color),
    );
  }
}
