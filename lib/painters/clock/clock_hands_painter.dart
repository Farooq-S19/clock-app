import 'dart:math' as math;
import 'package:flutter/material.dart';

class ClockHandsPainter extends CustomPainter {

  final DateTime time;

  final ThemeData theme;

  ClockHandsPainter(
      this.time,
      this.theme,
      );

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width / 2;

    final hour =
        (time.hour % 12 + time.minute / 60) *
            math.pi /
            6;

    final minute =
        (time.minute + time.second / 60) *
            math.pi /
            30;

    final second =
        (time.second +
            time.millisecond / 1000) *
            math.pi /
            30;

    _hand(
      canvas,
      center,
      hour,
      radius * .46,
      6,
      theme.colorScheme.primary,
    );

    _hand(
      canvas,
      center,
      minute,
      radius * .65,
      4,
      theme.colorScheme.onSurface,
    );

    _hand(
      canvas,
      center,
      second,
      radius * .78,
      2,
      Colors.redAccent,
    );
  }

  void _hand(
    Canvas canvas,
    Offset center,
    double angle,
    double length,
    double width,
    Color color,
    ) {

  final end = Offset(
    center.dx +
        length *
            math.cos(
                angle - math.pi / 2),
    center.dy +
        length *
            math.sin(
                angle - math.pi / 2),
  );

  canvas.drawShadow(
    Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(end.dx, end.dy),
    Colors.black26,
    3,
    false,
  );

  canvas.drawLine(
    center,
    end,
    Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = width
      ..color = color,
  );
}

  @override
  bool shouldRepaint(
      covariant ClockHandsPainter oldDelegate,
      ) {
    return true;
  }
}