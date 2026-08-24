import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../data/models/category_model.dart';

/// قائمة الأقسام الأفقية
class CategoriesList extends StatelessWidget {
  final List<CategoryModel> categories;
  final int? selectedCategoryId;
  final ValueChanged<int> onCategoryTap;

  const CategoriesList({
    super.key,
    required this.categories,
    this.selectedCategoryId,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // العنوان
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'الأقسام',
            style: AppTextStyles.headingSmall.copyWith(fontSize: 18),
          ),
        ),
        const SizedBox(height: 12),

        // القائمة الأفقية
        SizedBox(
          height: 105,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = category.id == selectedCategoryId;
              return _buildCategoryItem(category, isSelected);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(CategoryModel category, bool isSelected) {
    return GestureDetector(
      onTap: () => onCategoryTap(category.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        width: 80,
        child: Column(
          children: [
            // صورة القسم
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppColors.secondary.withAlpha(26)
                    : AppColors.white,
                border: Border.all(
                  color: isSelected
                      ? AppColors.secondary
                      : AppColors.greyLight,
                  width: isSelected ? 2.5 : 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.secondary.withAlpha(51),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: AppColors.shadow.withAlpha(13),
                          blurRadius: 8,
                        ),
                      ],
              ),
              child: ClipOval(
                child: category.thumbnailUrl != null
                    ? CachedNetworkImage(
                        imageUrl: category.thumbnailUrl!,
                        width: 65,
                        height: 65,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.greyBackground,
                          child: Icon(
                            Icons.dashboard_customize_rounded,
                            size: 28,
                            color: isSelected
                                ? AppColors.secondary
                                : AppColors.grey,
                          ),
                        ),
                        errorWidget: (context, url, error) => Icon(
                          Icons.dashboard_customize_rounded,
                          size: 28,
                          color: isSelected
                              ? AppColors.secondary
                              : AppColors.grey,
                        ),
                      )
                    : Icon(
                        Icons.dashboard_customize_rounded,
                        size: 28,
                        color:
                            isSelected ? AppColors.secondary : AppColors.grey,
                      ),
              ),
            ),
            const SizedBox(height: 8),

            // اسم القسم
            Text(
              category.name,
              style: AppTextStyles.categoryLabel.copyWith(
                color: isSelected
                    ? AppColors.secondary
                    : AppColors.textPrimary,
                fontWeight:
                    isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
