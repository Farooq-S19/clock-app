import 'package:flutter/material.dart';

class SecondaryIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const SecondaryIconButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 56,
      height: 56,
      child: IconButton.filledTonal(
        onPressed: onPressed,
        icon: Icon(icon),
        style: IconButton.styleFrom(
          backgroundColor:
              theme.colorScheme.secondaryContainer,
          foregroundColor:
              theme.colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }
}