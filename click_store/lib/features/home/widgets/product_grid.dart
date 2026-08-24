import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/loading_widget.dart';
import '../providers/products_provider.dart';
import 'product_card.dart';

/// شبكة المنتجات مع Infinite Scroll
class ProductGrid extends ConsumerWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productsProvider);

    if (state.isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 8),
        child: ProductsGridShimmer(),
      );
    }

    if (state.hasError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: ApiErrorWidget(
          message: state.errorMessage,
          onRetry: () {
            ref.read(productsProvider.notifier).loadProducts(
                  categoryId: state.categoryId,
                );
          },
        ),
      );
    }

    if (state.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: EmptyWidget(
          title: 'لا توجد منتجات',
          message: 'لا توجد منتجات في هذا القسم حالياً',
          icon: Icons.shopping_bag_outlined,
        ),
      );
    }

    if (state.hasData) {
      return _buildProductsList(context, ref, state);
    }

    return const SizedBox.shrink();
  }

  Widget _buildProductsList(
      BuildContext context, WidgetRef ref, ProductsState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // العنوان
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                'المنتجات',
                style: AppTextStyles.headingSmall.copyWith(fontSize: 18),
              ),
              const Spacer(),
              Text(
                '${state.pagination?.total ?? 0} منتج',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // شبكة المنتجات
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemCount: state.products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: state.products[index]);
          },
        ),

        // زر تحميل المزيد أو Loading
        if (state.hasNextPage)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: state.isLoadingMore
                  ? const CircularProgressIndicator(
                      color: AppColors.secondary,
                      strokeWidth: 2.5,
                    )
                  : SizedBox(
                      width: 200,
                      height: 44,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ref
                              .read(productsProvider.notifier)
                              .loadMoreProducts();
                        },
                        icon: const Icon(Icons.expand_more_rounded, size: 20),
                        label: const Text('تحميل المزيد'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.secondary,
                          side: const BorderSide(color: AppColors.secondary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
      ],
    );
  }
}
