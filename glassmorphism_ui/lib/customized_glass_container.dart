import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

class CustomizedGlassContainer extends StatelessWidget {
  const CustomizedGlassContainer({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.child,
  });

  final double width;
  final double height;
  final double borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    
    return GlassmorphicContainer(
      width: width,
      height: height,
      borderRadius: borderRadius,
      blur: 20,
      border: 2,
      linearGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFffffff).withValues(alpha:0.1),
          Color(0xFFFFFFFF).withValues(alpha:0.05),
        ],
        stops: [0.1, 1],
      ),
      borderGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFffffff).withValues(alpha:0.5),
          Color((0xFFFFFFFF)).withValues(alpha:0.5),
        ],
      ),
      child:child
    );
  }
}
