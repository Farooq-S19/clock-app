import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_size.dart';
import '../widgets/analog_clock.dart';
import '../widgets/common/animated_number.dart';
import '../widgets/common/app_scaffold.dart';
import '../widgets/common/page_title.dart';

class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key});

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
  late final Timer _timer;

  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted) {
          setState(() {
            now = DateTime.now();
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get greeting {
    final h = now.hour;

    if (h < 12) return "Good Morning";
    if (h < 17) return "Good Afternoon";
    if (h < 21) return "Good Evening";

    return "Good Night";
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final clockSize =
        AppSize.analogClock(context).clamp(
      220.0,
      280.0,
    );

    return AppScaffold(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              greeting,
              style: theme.textTheme.bodyLarge,
            ),

            const SizedBox(height: 4),

            const PageTitle(
              title: "Clock",
            ),

            const SizedBox(height: 28),

            Center(
              child: AnalogClock(
                size: clockSize,
              ),
            ),

            const SizedBox(height: 28),

            Center(
              child: AnimatedNumber(
                value: DateFormat(
                  "HH:mm:ss",
                ).format(now),
                style: theme.textTheme.displayMedium
                    ?.copyWith(
                  fontWeight:
                      FontWeight.w300,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Center(
              child: Text(
                DateFormat(
                  "EEEE",
                ).format(now),
                style: theme.textTheme.titleLarge,
              ),
            ),

            Center(
              child: Text(
                DateFormat(
                  "d MMMM yyyy",
                ).format(now),
                style: theme.textTheme.bodyLarge,
              ),
            ),

            const SizedBox(height: 32),

            Card(
              elevation: 0,
              child: ListTile(
                leading: const Icon(
                  Icons.public,
                ),
                title: const Text(
                  "Asia/Kolkata",
                ),
                subtitle: const Text(
                  "UTC +05:30",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}