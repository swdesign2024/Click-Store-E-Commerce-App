/// الاستثناء الأساسي للتطبيق
abstract class AppException implements Exception {
  final String message;

  const AppException(this.message);

  @override
  String toString() => message;
}

/// خطأ في السيرفر
class ServerException extends AppException {
  final int? statusCode;

  const ServerException(super.message, {this.statusCode});
}

/// خطأ في الشبكة (لا يوجد إنترنت)
class NetworkException extends AppException {
  const NetworkException(super.message);
}

/// خطأ في التخزين المحلي
class CacheException extends AppException {
  const CacheException(super.message);
}

/// خطأ في المصادقة (401)
class AuthException extends AppException {
  const AuthException(super.message);
}

/// خطأ تحقق من البيانات (422 / 400) مع أخطاء حقول محددة
class ValidationException extends AppException {
  final Map<String, List<String>> fieldErrors;

  const ValidationException(super.message, {this.fieldErrors = const {}});

  /// الحصول على أول خطأ لحقل محدد
  String? getFieldError(String field) {
    final errors = fieldErrors[field];
    return errors != null && errors.isNotEmpty ? errors.first : null;
  }
}
