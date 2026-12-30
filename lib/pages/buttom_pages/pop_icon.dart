import 'dart:math';

import 'package:material_ui/material_ui.dart';

// Icon that pops up once when its tab is selected
class PopIcon extends StatelessWidget {
  final IconData icon;

  const new(this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 220),
      builder: (context, value, child) {
        final pop = sin(value * pi); // goes 0 -> 1 -> 0
        return Transform.translate(
          offset: Offset(0, -5 * pop),
          child: Transform.scale(scale: 1 + 0.14 * pop, child: child),
        );
      },
      child: Icon(icon),
    );
  }
}
