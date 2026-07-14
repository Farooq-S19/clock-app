import 'package:flutter/material.dart';

class ThemeTile extends StatelessWidget {

  final bool dark;

  final VoidCallback onTap;

  const ThemeTile({
    super.key,
    required this.dark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: Icon(

        dark
            ? Icons.dark_mode_rounded
            : Icons.light_mode_rounded,

      ),

      title: Text(
        dark
            ? "Dark Theme"
            : "Light Theme",
      ),

      trailing: const Icon(
        Icons.chevron_right,
      ),

      onTap: onTap,
    );
  }
}