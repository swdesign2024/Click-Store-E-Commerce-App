import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../data/models/product_model.dart';

/// Bottom Sheet لاختيار وحدة السعر
class UnitSelector extends StatelessWidget {
  final List<PriceUnit> units;
  final PriceUnit? selectedUnit;
  final ValueChanged<PriceUnit> onUnitSelected;

  const UnitSelector({
    super.key,
    required this.units,
    this.selectedUnit,
    required this.onUnitSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // العنوان
          Row(
            children: [
              const Icon(
                Icons.straighten_rounded,
                color: AppColors.secondary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'اختر الوحدة',
                style: AppTextStyles.headingSmall,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'اختر وحدة القياس المناسبة لك',
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 8),

          // قائمة الوحدات
          ...units.map((unit) {
            final isSelected = selectedUnit?.unitsName == unit.unitsName;
            return _buildUnitItem(context, unit, isSelected);
          }),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildUnitItem(BuildContext context, PriceUnit unit, bool isSelected) {
    return GestureDetector(
      onTap: () {
        onUnitSelected(unit);
        Navigator.of(context).pop();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.secondary.withAlpha(20)
              : AppColors.greyBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.secondary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // أيقونة التحديد
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isSelected ? AppColors.secondary : AppColors.greyLight,
                border: Border.all(
                  color:
                      isSelected ? AppColors.secondary : AppColors.grey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: AppColors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 14),

            // اسم الوحدة
            Expanded(
              child: Text(
                unit.unitsName,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? AppColors.secondary
                      : AppColors.textPrimary,
                ),
              ),
            ),

            // السعر
            Text(
              '${unit.formattedPrice} ر.ي',
              style: AppTextStyles.priceMedium.copyWith(
                color: isSelected
                    ? AppColors.secondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// فتح Bottom Sheet لاختيار الوحدة
void showUnitSelector({
  required BuildContext context,
  required List<PriceUnit> units,
  PriceUnit? selectedUnit,
  required ValueChanged<PriceUnit> onUnitSelected,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: UnitSelector(
        units: units,
        selectedUnit: selectedUnit,
        onUnitSelected: onUnitSelected,
      ),
    ),
  );
}
