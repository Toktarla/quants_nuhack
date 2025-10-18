import 'package:flutter/material.dart';

enum SlideDirection { left, right, up, down }

class SlideFadeTransition extends StatelessWidget {
  const SlideFadeTransition({
    required this.child,
    required this.animation,
    this.direction = SlideDirection.left,
    super.key,
  });

  final Widget child;
  final Animation<double> animation;
  final SlideDirection direction;

  Offset getBeginOffset() {
    switch (direction) {
      case SlideDirection.left:
        return const Offset(1, 0);
      case SlideDirection.right:
        return const Offset(-1, 0);
      case SlideDirection.up:
        return const Offset(0, 1);
      case SlideDirection.down:
        return const Offset(0, -1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: getBeginOffset(),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
      child: child,
    );
  }
}
