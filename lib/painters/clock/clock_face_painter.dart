import 'dart:math' as math;
import 'package:flutter/material.dart';

class ClockFacePainter extends CustomPainter {
  final ThemeData theme;

  ClockFacePainter(this.theme);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width / 2;

    _drawShadow(canvas, center, radius);

    _drawFace(canvas, center, radius);

    _drawTicks(canvas, center, radius);

    _drawInnerRing(canvas, center, radius);
  }

  void _drawShadow(
      Canvas canvas,
      Offset center,
      double radius,
      ) {

    canvas.drawShadow(
      Path()
        ..addOval(
          Rect.fromCircle(
            center: center,
            radius: radius - 8,
          ),
        ),
      Colors.black.withOpacity(.18),
      18,
      true,
    );
  }

  void _drawFace(
      Canvas canvas,
      Offset center,
      double radius,
      ) {

    final rect = Rect.fromCircle(
      center: center,
      radius: radius - 8,
    );

    final gradient = RadialGradient(
      colors: theme.brightness == Brightness.dark
          ? [
        const Color(0xff262A34),
        const Color(0xff171A20),
      ]
          : [
        Colors.white,
        const Color(0xffF4F6FA),
      ],
    );

    canvas.drawCircle(
      center,
      radius - 8,
      Paint()
        ..shader = gradient.createShader(rect),
    );
  }

  void _drawInnerRing(
      Canvas canvas,
      Offset center,
      double radius,
      ) {

    canvas.drawCircle(
      center,
      radius - 12,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = theme.colorScheme.outlineVariant
            .withOpacity(.25),
    );
  }

  void _drawTicks(
      Canvas canvas,
      Offset center,
      double radius,
      ) {

    for (int i = 0; i < 60; i++) {

      final angle =
          i * math.pi / 30 - math.pi / 2;

      final hour = i % 5 == 0;

      final outer = Offset(
        center.dx +
            (radius - 18) *
                math.cos(angle),
        center.dy +
            (radius - 18) *
                math.sin(angle),
      );

      final inner = Offset(
        center.dx +
            (hour
                ? radius - 42
                : radius - 28) *
                math.cos(angle),
        center.dy +
            (hour
                ? radius - 42
                : radius - 28) *
                math.sin(angle),
      );

      canvas.drawLine(
        inner,
        outer,
        Paint()
          ..strokeCap =
          StrokeCap.round
          ..strokeWidth =
          hour ? 4 : 1.2
          ..color = hour
              ? theme.colorScheme.primary
              : theme.colorScheme.outline
              .withOpacity(.45),
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant ClockFacePainter oldDelegate,
      ) {
    return false;
  }
}