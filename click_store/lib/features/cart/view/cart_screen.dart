import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('السلة', style: TextStyle(color: AppColors.white)),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.secondary.withAlpha(26),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_cart_rounded,
                size: 80,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'سلة المشتريات',
              style: AppTextStyles.headingMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'الجزء الخاص بالسلة قيد التطوير.\nسيتم تفعيله لاحقاً للمتابعة مع الطلبات.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.greyDark,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
