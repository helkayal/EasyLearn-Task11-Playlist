import 'package:flutter/material.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class CustomIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  const CustomIcon({super.key, required this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GradientIcon(icon: Icons.circle, size: size),
        Icon(icon, size: size * .5, color: Colors.white),
      ],
    );
  }
}
