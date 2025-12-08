import 'package:flutter/material.dart';
import 'package:task11_playlist/core/utils/app_constants.dart';

class GradientIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  const GradientIcon({super.key, required this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return AppConstants.linearGradient.createShader(bounds);
      },
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}
