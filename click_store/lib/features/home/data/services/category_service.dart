import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_constants.dart';
import '../models/category_model.dart';

/// خدمة الأقسام
class CategoryService {
  final ApiClient _apiClient;

  CategoryService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  /// جلب الأقسام الرئيسية النشطة فقط
  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiClient.get(ApiConstants.categoriesEndpoint);

    final data = response.data['data'] as List<dynamic>? ?? [];

    final allCategories = data
        .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
        .toList();

    // فلترة: الأقسام النشطة والمنشورة فقط
    return allCategories.where((cat) => cat.isActive == 1 && cat.isPublished == 1).toList();
  }
}
