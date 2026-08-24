import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'api_constants.dart';
import '../error/exceptions.dart';
import '../storage/secure_storage.dart';

/// عميل HTTP مركزي باستخدام Dio مع دعم المصادقة
class ApiClient {
  late final Dio _dio;
  final SecureStorageService _storage;

  /// مفتاح التنقل العام لاستخدامه في حالة 401
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  ApiClient({SecureStorageService? storage})
      : _storage = storage ?? SecureStorageService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        headers: ApiConstants.headers,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
      ),
    );

    // Auth Interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            await _storage.clearAll();
            // توجيه المستخدم للقائمة الرئيسية (Guest Mode) عند انتهاء الجلسة
            navigatorKey.currentState?.pushNamedAndRemoveUntil('/main', (route) => false);
          }
          handler.next(error);
        },
      ),
    );

    // Logging
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        requestHeader: false,
        responseHeader: false,
      ),
    );
  }

  /// GET request
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// POST request
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// DELETE request
  Future<Response> delete(
    String path, {
    dynamic data,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
      );
      return response;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// معالجة أخطاء Dio وتحويلها لأخطاء مخصصة
  AppException _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.');
      case DioExceptionType.connectionError:
        return NetworkException('لا يوجد اتصال بالإنترنت.');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final responseData = e.response?.data;

        // استخراج رسائل الخطأ من الاستجابة
        if (responseData is Map<String, dynamic>) {
          // 422 Validation errors
          if (statusCode == 422 || statusCode == 400) {
            final errors = responseData['errors'] as Map<String, dynamic>?;
            final message = responseData['message'] as String?;
            if (errors != null) {
              return ValidationException(
                message ?? 'بيانات غير صحيحة',
                fieldErrors: errors.map((key, value) => MapEntry(
                  key,
                  value is List
                      ? value.map((e) => e.toString()).toList()
                      : [value.toString()],
                )),
              );
            }
            return ServerException(
              message ?? 'بيانات غير صحيحة',
              statusCode: statusCode,
            );
          }

          // 401 Unauthorized
          if (statusCode == 401) {
            return AuthException(
              responseData['message'] as String? ?? 'غير مصرح. يرجى تسجيل الدخول.',
            );
          }
        }

        // 500 Server Error
        if (statusCode != null && statusCode >= 500) {
          return ServerException('نواجه مشكلة حالياً. يرجى المحاولة لاحقاً.', statusCode: statusCode);
        }

        return ServerException(
          'خطأ في السيرفر: $statusCode',
          statusCode: statusCode,
        );
      case DioExceptionType.cancel:
        return ServerException('تم إلغاء الطلب.');
      default:
        return ServerException('حدث خطأ غير متوقع.');
    }
  }
}
