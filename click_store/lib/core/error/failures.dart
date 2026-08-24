/// Failure الأساسي
abstract class Failure {
  final String message;

  const Failure(this.message);

  @override
  String toString() => message;
}

/// فشل اتصال بالسيرفر
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'حدث خطأ أثناء تحميل البيانات.']);
}

/// فشل اتصال بالإنترنت
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'لا يوجد اتصال بالإنترنت.']);
}

/// فشل التخزين المحلي
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'خطأ في البيانات المحلية.']);
}
