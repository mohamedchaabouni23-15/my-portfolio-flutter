import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/home_title.dart';
import '../widgets/mosaic_background.dart';
import '../widgets/small_label.dart';
import '../widgets/student_card.dart';
import 'portfolio_page.dart';

/// Page d'accueil : elle POSSÈDE la liste des deux étudiants.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final StorageService _storage = StorageService();
  List<Student> _students = [];
  bool _isLoading = true; // vrai tant que les données ne sont pas lues

  @override
  void initState() {
    super.initState();
    _loadStudents(); // lancé UNE seule fois, à l'ouverture de la page
  }

  Future<void> _loadStudents() async {
    final students = await _storage.loadStudents();
    if (!mounted) return; // la page a pu être fermée pendant l'attente
    setState(() {
      _students = students;
      _isLoading = false;
    });
  }

  /// Ouvre le template avec l'étudiant choisi (Atelier 6 : push + paramètre).
  void _openPortfolio(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PortfolioPage(
          student: student,
          onChanged: _saveStudents, // le callback
        ),
      ),
    );
  }

  /// Appelée par PortfolioPage après chaque modification.
  Future<void> _saveStudents() async {
    setState(() {}); // met à jour les cartes de l'accueil (chiffres, couleur)
    await _storage.saveStudents(_students); // persistance
  }

  /// Efface la sauvegarde et revient aux données du fichier JSON.
  Future<void> _resetData() async {
    final confirmed = await showDialog(
      context: context,
      builder: (dialogContext) => const ConfirmDialog(
        title: 'Réinitialiser ?',
        message: 'Toutes les modifications seront perdues.',
        confirmLabel: 'Réinitialiser',
      ),
    );
    if (confirmed != true) return;
    await _storage.reset();
    await _loadStudents(); // relit portfolios.json
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Données de départ restaurées')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1er état : chargement
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    // 2e état : données prêtes
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: MosaicBackground(color: AppColors.sand)),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Row(
                  children: [
                    const SmallLabel('GLSI 3 · IIT Sfax · 2026'),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.restart_alt),
                      color: AppColors.mist,
                      tooltip: 'Réinitialiser',
                      onPressed: _resetData,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                HomeTitle(
                  color1: AppColors.accents[_students[0].accentIndex],
                  color2: AppColors.accents[_students[1].accentIndex],
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    const SmallLabel('Le binôme'),
                    const Spacer(),
                    SmallLabel('0${_students.length}'),
                  ],
                ),
                const SizedBox(height: 14),
                Column(children: _buildCards()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Une StudentCard par étudiant, avec un espace entre les cartes.
  List<Widget> _buildCards() {
    final List<Widget> cards = [];
    for (int i = 0; i < _students.length; i++) {
      cards.add(
        StudentCard(
          student: _students[i],
          number: i + 1,
          onTap: () => _openPortfolio(_students[i]),
        ),
      );
      cards.add(const SizedBox(height: 16));
    }
    return cards;
  }
}
