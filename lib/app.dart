import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/stopwatch_provider.dart';
import 'providers/timer_provider.dart';
import 'screens/home_screen.dart';

class ClockApp extends StatelessWidget {
  const ClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StopwatchProvider()),
        ChangeNotifierProvider(create: (_) => TimerProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Clock",

        theme: AppTheme.light,

        darkTheme: AppTheme.dark,

        themeMode: ThemeMode.system,

        home: const HomeScreen(),
      ),
    );
  }
}