import 'package:flutter/material.dart';

class IndicatorBar extends StatelessWidget {
  final double height;
  final double width;
  final Color color;
  final double borderRadius;

  const IndicatorBar({
    super.key,
    this.height = 4,
    this.width = 40,
    this.color = const Color(0xFF888888),
    this.borderRadius = 4,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}
