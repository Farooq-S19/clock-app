import 'package:flutter/material.dart';

import '../painters/clock/center_dot_painter.dart';
import '../painters/clock/clock_face_painter.dart';
import '../painters/clock/clock_hands_painter.dart';

class AnalogClock extends StatefulWidget {
  const AnalogClock({
    super.key,
    this.size = 300,
  });

  final double size;

  @override
  State<AnalogClock> createState() => _AnalogClockState();
}

class _AnalogClockState extends State<AnalogClock>
    with TickerProviderStateMixin {

  late final AnimationController _clockController;

  late final AnimationController _breathingController;

  late final Animation<double> _breathingAnimation;

  @override
  void initState() {
    super.initState();

    _clockController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();

    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);

    _breathingAnimation = Tween<double>(
      begin: 1,
      end: 1.015,
    ).animate(
      CurvedAnimation(
        parent: _breathingController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _clockController.dispose();
    _breathingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: Listenable.merge([
        _clockController,
        _breathingAnimation,
      ]),
      builder: (_, __) {

        final now = DateTime.now();

        return Transform.scale(
          scale: _breathingAnimation.value,
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: RepaintBoundary(
              child: Stack(
                fit: StackFit.expand,
                children: [

                  CustomPaint(
                    painter: ClockFacePainter(theme),
                  ),

                  CustomPaint(
                    painter: ClockHandsPainter(
                      now,
                      theme,
                    ),
                  ),

                  CustomPaint(
                    painter: CenterDotPainter(theme),
                  ),

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}