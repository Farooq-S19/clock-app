import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/timer_provider.dart';
import '../widgets/buttons/preset_chip.dart';
import '../widgets/buttons/primary_circle_button.dart';
import '../widgets/buttons/secondary_icon_button.dart';
import '../widgets/common/animated_number.dart';
import '../widgets/common/app_scaffold.dart';
import '../widgets/common/page_title.dart';
import '../widgets/timer/progress_ring.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TimerProvider>(
      builder: (_, provider, __) {
        return AppScaffold(
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: PageTitle(
                  title: "Timer",
                ),
              ),

              const Spacer(),

              ProgressRing(
                progress: provider.progress,
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    AnimatedNumber(
                      value: provider.formattedTime,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(
                            fontWeight:
                                FontWeight.w300,
                          ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      provider.isCompleted
                          ? "COMPLETED"
                          : provider.isRunning
                              ? "RUNNING"
                              : "READY",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment:
                    WrapAlignment.center,
                children: [
                  PresetChip(
                    label: "30s",
                    selected:
                        provider.duration ==
                        const Duration(
                          seconds: 30,
                        ),
                    onTap: () => provider
                        .setDuration(
                      const Duration(
                        seconds: 30,
                      ),
                    ),
                  ),
                  PresetChip(
                    label: "1m",
                    selected:
                        provider.duration ==
                        const Duration(
                          minutes: 1,
                        ),
                    onTap: () => provider
                        .setDuration(
                      const Duration(
                        minutes: 1,
                      ),
                    ),
                  ),
                  PresetChip(
                    label: "3m",
                    selected:
                        provider.duration ==
                        const Duration(
                          minutes: 3,
                        ),
                    onTap: () => provider
                        .setDuration(
                      const Duration(
                        minutes: 3,
                      ),
                    ),
                  ),
                  PresetChip(
                    label: "5m",
                    selected:
                        provider.duration ==
                        const Duration(
                          minutes: 5,
                        ),
                    onTap: () => provider
                        .setDuration(
                      const Duration(
                        minutes: 5,
                      ),
                    ),
                  ),
                  PresetChip(
                    label: "10m",
                    selected:
                        provider.duration ==
                        const Duration(
                          minutes: 10,
                        ),
                    onTap: () => provider
                        .setDuration(
                      const Duration(
                        minutes: 10,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  SecondaryIconButton(
                    icon:
                        Icons.refresh_rounded,
                    onPressed:
                        provider.reset,
                  ),

                  const SizedBox(width: 24),

                  PrimaryCircleButton(
                    icon: provider.isRunning
                        ? Icons.pause
                        : Icons.play_arrow,
                    onPressed:
                        provider.isRunning
                            ? provider.pause
                            : provider.start,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}