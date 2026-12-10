import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Barre d'onglets en pilule, onglet actif = couleur de l'étudiant.
/// Elle trouve toute seule le DefaultTabController de PortfolioPage.
class PortfolioTabBar extends StatelessWidget {
  final Color color;

  const PortfolioTabBar({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.dusk,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.line),
      ),
      child: TabBar(
        indicator: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: AppColors.ink,
        unselectedLabelColor: AppColors.sand,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
        tabs: const [
          Tab(text: 'Profil', height: 38),
          Tab(text: 'Compétences', height: 38),
          Tab(text: 'Projets', height: 38),
        ],
      ),
    );
  }
}
