import 'package:flutter/material.dart';

class DynamicBackground extends StatelessWidget {
  const DynamicBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary.withOpacity(0.1);

    return Stack(
      children: [
        Container(
          color: theme.scaffoldBackgroundColor,
        ),
        Positioned(
          top: -100,
          left: -120,
          child: _BackgorundShape(size: 300, color: color),
        ),
        Positioned(
          top: -150,
          left: -100,
          child: _BackgorundShape(size: 400, color: color),
        ),
        Positioned(
          top: 250,
          left: -50,
          child: _BackgorundShape(size: 300, color: color),
        ),
        Positioned(
          bottom: -80,
          right: -35,
          child: _BackgorundShape(size: 200, color: color),
        )
      ],
    );
  }
}

class _BackgorundShape extends StatelessWidget {
  final double size;
  final Color color;

  const _BackgorundShape({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
