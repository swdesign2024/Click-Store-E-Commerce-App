import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_constants.dart';
import '../models/ad_model.dart';

/// خدمة الإعلانات
class AdsService {
  final ApiClient _apiClient;

  AdsService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  /// جلب الإعلانات مع فلترة الصور فقط من نوع slide
  Future<List<AdModel>> getAds() async {
    final response = await _apiClient.get(ApiConstants.adsEndpoint);

    final data = response.data['data'] as List<dynamic>? ?? [];

    final allAds = data
        .map((json) => AdModel.fromJson(json as Map<String, dynamic>))
        .toList();

    // فلترة: فقط الإعلانات من نوع slide مع صورة
    return allAds.where((ad) => ad.isValidSlide).toList();
  }
}
