import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/product_model.dart';
import '../data/services/product_service.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/network_info.dart';

// === State ===
class ProductsState {
  final List<ProductModel> products;
  final PaginationModel? pagination;
  final bool isLoading;
  final bool isLoadingMore;
  final int? categoryId;
  final String? errorMessage;
  final bool isNetworkError;

  const ProductsState({
    this.products = const [],
    this.pagination,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.categoryId,
    this.errorMessage,
    this.isNetworkError = false,
  });

  ProductsState copyWith({
    List<ProductModel>? products,
    PaginationModel? pagination,
    bool? isLoading,
    bool? isLoadingMore,
    int? categoryId,
    String? errorMessage,
    bool? isNetworkError,
  }) {
    return ProductsState(
      products: products ?? this.products,
      pagination: pagination ?? this.pagination,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      categoryId: categoryId ?? this.categoryId,
      errorMessage: errorMessage,
      isNetworkError: isNetworkError ?? this.isNetworkError,
    );
  }

  bool get hasError => errorMessage != null;
  bool get isEmpty => !isLoading && products.isEmpty && !hasError;
  bool get hasData => products.isNotEmpty;
  bool get hasNextPage => pagination?.hasNextPage ?? false;
}

// === Notifier ===
class ProductsNotifier extends StateNotifier<ProductsState> {
  final ProductService _productService;
  final NetworkInfo _networkInfo;

  static const int _perPage = 10;

  ProductsNotifier({
    ProductService? productService,
    NetworkInfo? networkInfo,
  })  : _productService = productService ?? ProductService(),
        _networkInfo = networkInfo ?? NetworkInfo(),
        super(const ProductsState());

  /// تحميل منتجات قسم معين
  Future<void> loadProducts({int? categoryId}) async {
    state = ProductsState(isLoading: true, categoryId: categoryId);

    final isConnected = await _networkInfo.isConnected;
    if (!isConnected) {
      state = ProductsState(
        categoryId: categoryId,
        errorMessage: 'لا يوجد اتصال بالإنترنت',
        isNetworkError: true,
      );
      return;
    }

    try {
      final response = await _productService.getProducts(
        categoryId: categoryId,
        page: 1,
        perPage: _perPage,
      );

      state = ProductsState(
        products: response.products,
        pagination: response.pagination,
        categoryId: categoryId,
      );
    } on NetworkException {
      state = ProductsState(
        categoryId: categoryId,
        errorMessage: 'لا يوجد اتصال بالإنترنت',
        isNetworkError: true,
      );
    } on AppException catch (e) {
      state = ProductsState(
        categoryId: categoryId,
        errorMessage: e.message,
      );
    } catch (e) {
      state = ProductsState(
        categoryId: categoryId,
        errorMessage: 'حدث خطأ أثناء تحميل المنتجات',
      );
    }
  }

  /// تحميل المزيد من المنتجات (Pagination)
  Future<void> loadMoreProducts() async {
    if (!state.hasData) return;
    if (state.isLoadingMore) return;
    if (!state.hasNextPage) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final response = await _productService.getProducts(
        categoryId: state.categoryId,
        page: state.pagination!.currentPage + 1,
        perPage: _perPage,
      );

      state = ProductsState(
        products: [...state.products, ...response.products],
        pagination: response.pagination,
        categoryId: state.categoryId,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false);
    }
  }
}

// === Provider ===
final productsProvider =
    StateNotifierProvider<ProductsNotifier, ProductsState>(
  (ref) => ProductsNotifier(),
);
