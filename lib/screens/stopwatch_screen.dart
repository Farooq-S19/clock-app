import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/stopwatch_provider.dart';
import '../widgets/buttons/primary_circle_button.dart';
import '../widgets/buttons/secondary_icon_button.dart';
import '../widgets/cards/lap_card.dart';
import '../widgets/common/animated_number.dart';
import '../widgets/common/app_scaffold.dart';
import '../widgets/common/page_title.dart';

class StopwatchScreen extends StatelessWidget {
  const StopwatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StopwatchProvider>(
      builder: (_, provider, __) {
        final fastest = provider.fastestLap;
        final slowest = provider.slowestLap;

        return AppScaffold(
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: PageTitle(
                  title: "Stopwatch",
                ),
              ),

              const Spacer(),

              AnimatedNumber(
                value: provider.formattedTime,
                style: Theme.of(context)
                    .textTheme
                    .displayLarge
                    ?.copyWith(
                      fontWeight:
                          FontWeight.w300,
                    ),
              ),

              const SizedBox(height: 8),

              AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: 250,
                ),
                child: Text(
                  provider.isRunning
                      ? "RUNNING"
                      : "READY",
                  key: ValueKey(
                    provider.isRunning,
                  ),
                ),
              ),

              const SizedBox(height: 36),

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

                  const SizedBox(width: 24),

                  SecondaryIconButton(
                    icon: Icons.flag_rounded,
                    onPressed:
                        provider.isRunning
                            ? provider.addLap
                            : null,
                  ),
                ],
              ),

              const SizedBox(height: 36),

              Expanded(
                child: provider.laps.isEmpty
                    ? Center(
                        child: Text(
                          "No laps yet",
                          style: Theme.of(
                                  context)
                              .textTheme
                              .bodyLarge,
                        ),
                      )
                    : ListView.builder(
                        itemCount:
                            provider.laps.length,
                        itemBuilder:
                            (_, index) {
                          final lap =
                              provider
                                  .laps[index];

                          return LapCard(
                            lap: lap,
                            isFastest:
                                fastest ==
                                    lap,
                            isSlowest:
                                slowest ==
                                    lap,
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}