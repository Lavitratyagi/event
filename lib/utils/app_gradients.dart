import 'package:event/utils/theme.dart';
import 'package:flutter/material.dart';
import 'app_dimensions.dart';

class AppGradients {
  static const LinearGradient primary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.gradientStart,
      AppColors.gradientEnd,
    ],
  );

  static const LinearGradient next = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.nextGradientStart,
      AppColors.nextGradientEnd,
    ],
    stops: [
      AppDimensions.nextGradientStopStart,
      AppDimensions.nextGradientStopEnd,
    ],
  );
}
