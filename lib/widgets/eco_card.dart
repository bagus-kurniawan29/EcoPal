// lib/widgets/eco_card.dart

import 'package:flutter/material.dart';

class EcoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double elevation;

  const EcoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
    this.color = Colors.white,
    this.elevation = 2.0,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin,
      elevation: elevation,
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // Sudut lebih melengkung
      ),
      child: Padding(
        padding: padding!,
        child: child,
      ),
    );
  }
}