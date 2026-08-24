import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/ad_model.dart';
import '../data/models/category_model.dart';
import '../data/services/ads_service.dart';
import '../data/services/category_service.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/network_info.dart';

// === State ===
class HomeState {
  final List<AdModel> ads;
  final List<CategoryModel> categories;
  final int? selectedCategoryId;
  final bool isLoading;
  final String? errorMessage;
  final bool isNetworkError;

  const HomeState({
    this.ads = const [],
    this.categories = const [],
    this.selectedCategoryId,
    this.isLoading = false,
    this.errorMessage,
    this.isNetworkError = false,
  });

  HomeState copyWith({
    List<AdModel>? ads,
    List<CategoryModel>? categories,
    int? selectedCategoryId,
    bool? isLoading,
    String? errorMessage,
    bool? isNetworkError,
  }) {
    return HomeState(
      ads: ads ?? this.ads,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isNetworkError: isNetworkError ?? this.isNetworkError,
    );
  }

  bool get hasError => errorMessage != null;
  bool get hasData => ads.isNotEmpty || categories.isNotEmpty;
}

// === Notifier ===
class HomeNotifier extends StateNotifier<HomeState> {
  final AdsService _adsService;
  final CategoryService _categoryService;
  final NetworkInfo _networkInfo;

  HomeNotifier({
    AdsService? adsService,
    CategoryService? categoryService,
    NetworkInfo? networkInfo,
  })  : _adsService = adsService ?? AdsService(),
        _categoryService = categoryService ?? CategoryService(),
        _networkInfo = networkInfo ?? NetworkInfo(),
        super(const HomeState());

  /// تحميل بيانات الصفحة الرئيسية (إعلانات + أقسام)
  Future<void> loadHomeData() async {
    state = const HomeState(isLoading: true);

    // التحقق من الإنترنت
    final isConnected = await _networkInfo.isConnected;
    if (!isConnected) {
      state = const HomeState(
        errorMessage: 'لا يوجد اتصال بالإنترنت',
        isNetworkError: true,
      );
      return;
    }

    try {
      // تحميل البيانات بالتوازي
      final results = await Future.wait([
        _adsService.getAds(),
        _categoryService.getCategories(),
      ]);

      final allAds = results[0] as List<AdModel>;
      final ads = allAds.where((ad) => ad.isActive == 1).toList();
      final categories = results[1] as List<CategoryModel>;

      // اختيار أول قسم تلقائياً
      final selectedCategoryId =
          categories.isNotEmpty ? categories.first.id : null;

      state = HomeState(
        ads: ads,
        categories: categories,
        selectedCategoryId: selectedCategoryId,
      );
    } on NetworkException {
      state = const HomeState(
        errorMessage: 'لا يوجد اتصال بالإنترنت',
        isNetworkError: true,
      );
    } on AppException catch (e) {
      state = HomeState(errorMessage: e.message);
    } catch (e) {
      state = const HomeState(errorMessage: 'حدث خطأ أثناء تحميل البيانات');
    }
  }

  /// تحديد قسم
  void selectCategory(int categoryId) {
    if (state.hasData) {
      state = state.copyWith(selectedCategoryId: categoryId);
    }
  }
}

// === Provider ===
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>(
  (ref) => HomeNotifier(),
);
