import 'package:flutter/material.dart';

class FadeIn extends StatefulWidget {

  final Widget child;

  const FadeIn({
    super.key,
    required this.child,
  });

  @override
  State<FadeIn> createState() =>
      _FadeInState();
}

class _FadeInState
    extends State<FadeIn>
    with SingleTickerProviderStateMixin {

  late final AnimationController controller;

  @override
  void initState() {

    super.initState();

    controller = AnimationController(
      vsync: this,
      duration:
      const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return FadeTransition(

      opacity: controller,

      child: SlideTransition(

        position: Tween(
          begin: const Offset(0, .04),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: Curves.easeOutCubic,
          ),
        ),

        child: widget.child,

      ),

    );
  }
}