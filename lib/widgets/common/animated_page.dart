import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedPage extends StatelessWidget {
  final Widget child;

  const AnimatedPage({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return child
        .animate()
        .fade(duration: 300.ms)
        .slideY(begin: .05);
  }
}