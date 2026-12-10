import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'tap_scale.dart';

/// Choix de la couleur du portfolio : un rond par couleur de AppColors.
/// Il ne garde rien en mémoire : il prévient le parent avec onChanged (Atelier 9).
class AccentPicker extends StatelessWidget {
  final int selected; // position de la couleur choisie
  final void Function(int index) onChanged;

  const AccentPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      // List.generate : crée un rond pour chaque position 0, 1, 2...
      children: List.generate(
        AppColors.accents.length,
        (index) => _colorButton(index),
      ),
    );
  }

  /// Un rond de couleur + son nom. Coche si c'est la couleur choisie.
  Widget _colorButton(int index) {
    final isSelected = index == selected;

    return TapScale(
      onTap: () => onChanged(index),
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            // AnimatedContainer : l'anneau apparaît en douceur (200 ms)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.parchment : Colors.transparent,
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.accents[index],
                child: isSelected
                    ? const Icon(Icons.check, color: AppColors.ink)
                    : null,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppColors.accentNames[index],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 11,
                color: AppColors.sand,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
