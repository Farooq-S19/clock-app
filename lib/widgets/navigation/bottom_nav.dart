import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          8,
          16,
          16,
        ),
        child: Material(
          elevation: 8,
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(28),
          clipBehavior: Clip.antiAlias,
          child: NavigationBar(
            height: 72,
            selectedIndex: index,
            onDestinationSelected: onTap,
            backgroundColor: Colors.transparent,
            elevation: 0,
            animationDuration:
                const Duration(milliseconds: 350),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.schedule_outlined),
                selectedIcon: Icon(Icons.schedule),
                label: "Clock",
              ),
              NavigationDestination(
                icon: Icon(Icons.timer_outlined),
                selectedIcon: Icon(Icons.timer),
                label: "Stopwatch",
              ),
              NavigationDestination(
                icon: Icon(Icons.hourglass_bottom_outlined),
                selectedIcon:
                    Icon(Icons.hourglass_bottom),
                label: "Timer",
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
          ),
        ),
      ),
    );
  }
}