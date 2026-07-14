import 'package:flutter/material.dart';

import '../../models/lap.dart';

class LapCard extends StatelessWidget {
  final Lap lap;
  final bool isFastest;
  final bool isSlowest;

  const LapCard({
    super.key,
    required this.lap,
    this.isFastest = false,
    this.isSlowest = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color? badgeColor;
    IconData? badgeIcon;

    if (isFastest) {
      badgeColor = Colors.green;
      badgeIcon = Icons.arrow_upward_rounded;
    } else if (isSlowest) {
      badgeColor = Colors.orange;
      badgeIcon = Icons.arrow_downward_rounded;
    }

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              child: Text(
                "${lap.number}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    "Lap ${lap.number}",
                    style:
                        theme.textTheme.titleMedium,
                  ),

                  Text(
                    "Split ${lap.lapFormatted}",
                    style:
                        theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),

            if (badgeIcon != null)
              Icon(
                badgeIcon,
                color: badgeColor,
                size: 20,
              ),

            const SizedBox(width: 12),

            Text(
              lap.totalFormatted,
              style: theme.textTheme.titleMedium
                  ?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}