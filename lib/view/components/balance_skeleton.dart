import 'package:flutter/material.dart';

/// Gray boxes shown while the balance loads.
class BalanceSkeleton extends StatelessWidget {
  const BalanceSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Column(
      children: [
        for (int i = 0; i < 4; i++)
          Container(
            height: i == 0 ? 96 : 56,
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
      ],
    );
  }
}
