import 'package:flutter/material.dart';

import '../widgets/navigation/bottom_nav.dart';
import 'clock_screen.dart';
import 'settings_screen.dart';
import 'stopwatch_screen.dart';
import 'timer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    ClockScreen(),
    StopwatchScreen(),
    TimerScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey(currentIndex),
          child: pages[currentIndex],
        ),
      ),

      bottomNavigationBar: AppBottomNav(
        index: currentIndex,
        onTap: (value) {
          if (value == currentIndex) return;

          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}