import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../features/auth/presentation/screens/login_screen.dart';
import '../../../features/auth/presentation/screens/profile_screen.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/home_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/home_header.dart';
import '../widgets/ads_slider.dart';
import '../widgets/categories_list.dart';
import '../widgets/product_grid.dart';

/// الشاشة الرئيسية
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // مراقبة التمرير للـ Infinite Scroll
    _scrollController.addListener(_onScroll);

    // تحميل البيانات بعد البناء الأول
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeProvider.notifier).loadHomeData();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productsProvider.notifier).loadMoreProducts();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onProfileTap() {
    final authState = ref.read(authProvider);
    if (authState.isLoggedIn) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  void _onCategoryTap(int categoryId) {
    ref.read(homeProvider.notifier).selectCategory(categoryId);
    ref.read(productsProvider.notifier).loadProducts(categoryId: categoryId);
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);

    // الاستماع لتغيرات الحالة لتحميل المنتجات عند نجاح تحميل البيانات
    ref.listen<HomeState>(homeProvider, (previous, next) {
      if (!next.isLoading &&
          !next.hasError &&
          next.hasData &&
          next.selectedCategoryId != null) {
        // تحميل فقط إذا كانت الحالة السابقة loading أو خطأ
        final prevWasLoading = previous?.isLoading ?? true;
        final prevHadError = previous?.hasError ?? false;
        if (prevWasLoading || prevHadError) {
          ref
              .read(productsProvider.notifier)
              .loadProducts(categoryId: next.selectedCategoryId);
        }
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header ثابت
          HomeHeader(onProfileTap: _onProfileTap),

          // المحتوى
          Expanded(
            child: _buildContent(homeState),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(HomeState state) {
    if (state.isLoading) {
      return const SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            SliderShimmer(),
            SizedBox(height: 24),
            CategoriesShimmer(),
            SizedBox(height: 24),
            ProductsGridShimmer(),
          ],
        ),
      );
    }

    if (state.hasError) {
      if (state.isNetworkError) {
        return NoInternetWidget(
          onRetry: () => ref.read(homeProvider.notifier).loadHomeData(),
        );
      }
      return ApiErrorWidget(
        message: state.errorMessage,
        onRetry: () => ref.read(homeProvider.notifier).loadHomeData(),
      );
    }

    if (state.hasData) {
      return RefreshIndicator(
        color: AppColors.secondary,
        onRefresh: () async {
          await ref.read(homeProvider.notifier).loadHomeData();
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // السلايدر
              AdsSlider(ads: state.ads),
              const SizedBox(height: 24),

              // الأقسام
              CategoriesList(
                categories: state.categories,
                selectedCategoryId: state.selectedCategoryId,
                onCategoryTap: _onCategoryTap,
              ),
              const SizedBox(height: 24),

              // المنتجات
              const ProductGrid(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
