import 'package:flutter/material.dart';

class AnimatedNumber extends StatelessWidget {

  final String value;

  final TextStyle? style;

  const AnimatedNumber({
    super.key,
    required this.value,
    this.style,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedSwitcher(

      duration:
          const Duration(milliseconds: 250),

      switchInCurve:
          Curves.easeOutCubic,

      switchOutCurve:
          Curves.easeInCubic,

      transitionBuilder:
          (child, animation) {

        return FadeTransition(

          opacity: animation,

          child: SlideTransition(

            position: Tween<Offset>(
              begin: const Offset(
                0,
                .08,
              ),
              end: Offset.zero,
            ).animate(animation),

            child: child,

          ),

        );
      },

      child: Text(

        value,

        key: ValueKey(value),

        style: style,

      ),

    );
  }
}