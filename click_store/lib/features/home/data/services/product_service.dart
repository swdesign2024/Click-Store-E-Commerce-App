import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_constants.dart';
import '../models/product_model.dart';

/// خدمة المنتجات
class ProductService {
  final ApiClient _apiClient;

  ProductService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  /// جلب المنتجات مع دعم الترقيم والتصفية حسب القسم
  Future<ProductsResponse> getProducts({
    int? categoryId,
    int page = 1,
    int perPage = 10,
  }) async {
    final queryParams = <String, dynamic>{
      'per_page': perPage,
      'page': page,
    };

    if (categoryId != null) {
      queryParams['categorysId'] = categoryId;
    }

    final response = await _apiClient.get(
      ApiConstants.productsEndpoint,
      queryParameters: queryParams,
    );

    final data = response.data['data'] as List<dynamic>? ?? [];
    final meta = response.data['meta'] as Map<String, dynamic>? ?? {};
    final paginationJson =
        meta['pagination'] as Map<String, dynamic>? ?? {};

    final products = data
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();

    final pagination = PaginationModel.fromJson(paginationJson);

    return ProductsResponse(
      products: products,
      pagination: pagination,
    );
  }
}
