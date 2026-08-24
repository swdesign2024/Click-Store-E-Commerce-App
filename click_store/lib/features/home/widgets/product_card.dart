import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/image_placeholder.dart';
import '../data/models/product_model.dart';
import 'unit_selector.dart';

/// بطاقة المنتج
class ProductCard extends StatefulWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late PriceUnit _selectedUnit;

  @override
  void initState() {
    super.initState();
    _selectedUnit = widget.product.pricesUnits.isNotEmpty
        ? widget.product.pricesUnits.first
        : PriceUnit(
            unitsName: '',
            price: widget.product.price,
          );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withAlpha(20),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  widget.product.thumbnailUrl != null
                      ? CachedNetworkImage(
                          imageUrl: widget.product.thumbnailUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.greyBackground,
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              const ImagePlaceholder(
                            icon: Icons.shopping_bag_rounded,
                            borderRadius: BorderRadius.zero,
                          ),
                        )
                      : const ImagePlaceholder(
                          icon: Icons.shopping_bag_rounded,
                          borderRadius: BorderRadius.zero,
                        ),

                  // شارة الوحدات المتعددة
                  if (widget.product.hasMultipleUnits)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.swap_horiz_rounded,
                              size: 14,
                              color: AppColors.white,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.product.pricesUnits.length} وحدات',
                              style: AppTextStyles.overline.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // تفاصيل المنتج
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // اسم المنتج
                  Expanded(
                    child: Text(
                      widget.product.name,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // السعر والوحدة
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_selectedUnit.formattedPrice} ر.ي',
                              style: AppTextStyles.priceMedium,
                            ),
                            if (_selectedUnit.unitsName.isNotEmpty)
                              Text(
                                _selectedUnit.unitsName,
                                style: AppTextStyles.priceUnit,
                              ),
                          ],
                        ),
                      ),

                      // زر اختيار الوحدة
                      if (widget.product.hasMultipleUnits)
                        GestureDetector(
                          onTap: () {
                            showUnitSelector(
                              context: context,
                              units: widget.product.pricesUnits,
                              selectedUnit: _selectedUnit,
                              onUnitSelected: (unit) {
                                setState(() => _selectedUnit = unit);
                              },
                            );
                          },
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withAlpha(26),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.unfold_more_rounded,
                              size: 18,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
