import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Placeholder للصور في حالة الخطأ أو عدم وجود صورة
class ImagePlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  final IconData icon;
  final double iconSize;
  final BorderRadius? borderRadius;

  const ImagePlaceholder({
    super.key,
    this.width,
    this.height,
    this.icon = Icons.image_outlined,
    this.iconSize = 40,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.greyBackground,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.greyLight.withAlpha(128),
          width: 1,
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: AppColors.grey.withAlpha(128),
        ),
      ),
    );
  }
}
