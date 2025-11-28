import 'package:flutter/material.dart';
import 'dart:ui'; // Required for the blur effect

class GlassCard extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget child;
  final VoidCallback? onTap;

  const GlassCard({
    super.key, 
    this.width, 
    this.height, 
    required this.child, 
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20), // Rounded corners
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // The Blur
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05), // 5% opaque white
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.1), // Subtle white border
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}