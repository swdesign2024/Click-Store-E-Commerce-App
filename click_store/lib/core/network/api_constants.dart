/// ثوابت الـ API
class ApiConstants {
  ApiConstants._();

  /// الرابط الأساسي
  static const String baseUrl = 'https://demodelivery.now-ye.com/api/v1/';

  /// الـ Headers الثابتة
  static const Map<String, String> headers = {
    'Accept': 'application/json',
  };

  /// نقاط النهاية - المتجر
  static const String adsEndpoint = 'advert/madverts';
  static const String categoriesEndpoint = 'tags/categories';
  static const String productsEndpoint = 'shop/products';

  /// نقاط النهاية - المصادقة
  static const String registerEndpoint = 'auth/register';
  static const String registerValidatorEndpoint = 'auth/register-validator';
  static const String loginEndpoint = 'auth/login';
  static const String deleteAccountEndpoint = 'auth/deleteaccount';

  /// مدة الانتظار
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
