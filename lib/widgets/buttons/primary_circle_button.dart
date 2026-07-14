import 'package:flutter/material.dart';

class PrimaryCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const PrimaryCircleButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 72,
      height: 72,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          shape: const CircleBorder(),
          elevation: 0,
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
        ),
        child: Icon(
          icon,
          size: 32,
        ),
      ),
    );
  }
}