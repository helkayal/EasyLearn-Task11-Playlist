import 'package:flutter/material.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';

class AppConstants {
  static const Gradient linearGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.blueColor, AppColors.purpleColor],
  );

  static const Gradient circleGradient = RadialGradient(
    center: Alignment.center,
    radius: 0.5,
    colors: [AppColors.blueColor, AppColors.purpleColor, AppColors.blackColor],
    stops: [0.0, 0.5, 1.0],
  );
}
