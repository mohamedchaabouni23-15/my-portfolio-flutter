import 'dart:math'; // pi
import 'package:flutter/material.dart';

/// Décor : une grille d'étoiles à 8 branches (comme les zelliges tunisiens).
class MosaicBackground extends StatelessWidget {
  final Color color;

  const MosaicBackground({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    // IgnorePointer : le décor ne bloque jamais les clics.
    return IgnorePointer(
      child: CustomPaint(size: Size.infinite, painter: _StarsPainter(color)),
    );
  }
}

/// CustomPainter : on dessine nous-mêmes sur un Canvas (comme sur une feuille).
class _StarsPainter extends CustomPainter {
  final Color color;

  _StarsPainter(this.color);

  static const double tile = 64; // distance entre deux étoiles

  @override
  void paint(Canvas canvas, Size size) {
    // ".." (cascade) : plusieurs réglages sur le même objet Paint.
    final paint = Paint()
      ..color = color.withValues(alpha: 0.10)
      // contour seulement, pas de remplissage
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    // Un carré de 28 px centré sur le point (0, 0).
    final square = Rect.fromCenter(center: Offset.zero, width: 28, height: 28);

    for (double y = 0; y < size.height + tile; y += tile) {
      for (double x = 0; x < size.width + tile; x += tile) {
        canvas.save(); // mémorise la position du "crayon"
        canvas.translate(x, y); // se place au centre de l'étoile
        canvas.drawRect(square, paint); // 1er carré
        canvas.rotate(pi / 4); // tourne de 45°
        canvas.drawRect(square, paint); // 2e carré -> étoile à 8 branches
        canvas.restore(); // revient à la position mémorisée
      }
    }
  }

  /// Redessiner seulement si la couleur change.
  @override
  bool shouldRepaint(_StarsPainter oldDelegate) => oldDelegate.color != color;
}
