import 'package:flutter/material.dart';

/// Rend un widget cliquable avec une petite animation :
/// il rétrécit un peu pendant qu'on appuie (effet "bouton pressé").
/// Réutilisé par toutes les cartes cliquables.
class TapScale extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const TapScale({super.key, required this.child, required this.onTap});

  @override
  State<TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<TapScale> {
  bool _pressed = false; // vrai pendant que le doigt appuie

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) => setState(() => _pressed = true), // doigt posé
      onTapUp: (details) => setState(() => _pressed = false), // doigt levé
      onTapCancel: () => setState(() => _pressed = false), // doigt glissé
      onTap: widget.onTap,
      // AnimatedScale : Flutter anime tout seul le passage de 1 à 0.96.
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}
