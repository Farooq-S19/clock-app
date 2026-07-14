import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double progress;
  final double size;
  final Widget child;

  const ProgressRing({
    super.key,
    required this.progress,
    required this.child,
    this.size = 280,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ProgressRingPainter(
          progress: progress,
          theme: Theme.of(context),
        ),
        child: Center(
          child: child,
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final ThemeData theme;

  const _ProgressRingPainter({
    required this.progress,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width / 2 - stroke;

    final background = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color =
          theme.colorScheme.surfaceContainerHighest;

    canvas.drawCircle(
      center,
      radius,
      background,
    );

    final foreground = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = theme.colorScheme.primary;

    canvas.drawArc(
      Rect.fromCircle(
        center: center,
        radius: radius,
      ),
      -math.pi / 2,
      progress * 2 * math.pi,
      false,
      foreground,
    );
  }

  @override
  bool shouldRepaint(
      covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}