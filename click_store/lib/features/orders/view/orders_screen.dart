import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('الطلبات', style: TextStyle(color: AppColors.white)),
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
                Icons.receipt_long_rounded,
                size: 80,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'صفحة الطلبات',
              style: AppTextStyles.headingMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'هذه الصفحة قيد التطوير حالياً.\nنعمل على توفير أفضل تجربة لك قريباً!',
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
