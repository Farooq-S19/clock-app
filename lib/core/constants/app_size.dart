import 'package:flutter/material.dart';

class AppSize {
  AppSize._();

  static double width(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double height(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static bool isTablet(BuildContext context) =>
      width(context) > 600;

  static double analogClock(BuildContext context) {
    final w = width(context);

    if (w > 900) return 420;

    if (w > 600) return 340;

    return w * .70;
  }

  static double progressRing(BuildContext context) {
    final w = width(context);

    if (w > 900) return 360;

    if (w > 600) return 300;

    return w * .72;
  }
}