import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_radius.dart';

ThemeData lightTheme = FlexThemeData.light(
  scheme: FlexScheme.blue,
  useMaterial3: true,
  surfaceMode: FlexSurfaceMode.highScaffoldLowSurface,
  blendLevel: 8,
).copyWith(
  textTheme: GoogleFonts.robotoTextTheme(),
  cardTheme: const CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.card,
    ),
  ),
);