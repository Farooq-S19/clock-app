import 'package:flutter/material.dart';

class CenterDotPainter extends CustomPainter {
  final ThemeData theme;

  CenterDotPainter(this.theme);

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    canvas.drawShadow(
      Path()
        ..addOval(
          Rect.fromCircle(
            center: center,
            radius: 10,
          ),
        ),
      Colors.black26,
      8,
      true,
    );

    canvas.drawCircle(
      center,
      10,
      Paint()
        ..color =
            theme.colorScheme.primary,
    );

    canvas.drawCircle(
      center,
      4,
      Paint()
        ..color =
            theme.colorScheme.onPrimary,
    );
  }

  @override
  bool shouldRepaint(
      covariant CenterDotPainter oldDelegate,
      ) {
    return false;
  }
}