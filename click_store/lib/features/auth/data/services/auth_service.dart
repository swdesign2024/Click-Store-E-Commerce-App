import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// نتيجة عملية المصادقة
class AuthResult {
  final String token;
  final UserModel? user;

  const AuthResult({required this.token, this.user});
}

/// نتيجة التحقق المسبق
class ValidatorResult {
  final bool isValid;
  final Map<String, List<String>> errors;

  const ValidatorResult({required this.isValid, this.errors = const {}});
}

/// خدمة المصادقة (API)
class AuthService {
  final ApiClient _apiClient;

  AuthService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  /// تسجيل حساب جديد
  Future<AuthResult> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String passwordConfirmation,
    int countryId = 1,
    int stateId = 1,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.registerEndpoint,
      data: {
        'name': name,
        'email': email,
        'mobile': mobile,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'country_id': countryId,
        'state_id': stateId,
      },
    );

    final data = response.data as Map<String, dynamic>;

    // استخراج التوكن
    String token = '';
    if (data.containsKey('token_data') && data['token_data'] is Map) {
      token = (data['token_data'] as Map)['token'] as String? ?? '';
    } else if (data.containsKey('token')) {
      token = data['token'] as String? ?? '';
    }

    if (token.isEmpty) {
      throw const ServerException('لم يتم الحصول على التوكن.');
    }

    // استخراج بيانات المستخدم
    UserModel? user;
    if (data.containsKey('user_data') && data['user_data'] is Map<String, dynamic>) {
      user = UserModel.fromJson(data['user_data'] as Map<String, dynamic>);
    }

    return AuthResult(token: token, user: user);
  }

  /// التحقق المسبق من البيانات (email/mobile)
  Future<ValidatorResult> registerValidator({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.registerValidatorEndpoint,
        data: {
          'name': name,
          'email': email,
          'mobile': mobile,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'country_id': 1,
          'state_id': 1,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final status = data['status'] as bool? ?? false;

      if (status) {
        return const ValidatorResult(isValid: true);
      }

      // استخراج الأخطاء
      final errors = <String, List<String>>{};
      if (data.containsKey('errors') && data['errors'] is Map) {
        final errMap = data['errors'] as Map<String, dynamic>;
        errMap.forEach((key, value) {
          errors[key] = value is List
              ? value.map((e) => e.toString()).toList()
              : [value.toString()];
        });
      }

      return ValidatorResult(isValid: false, errors: errors);
    } on ValidationException catch (e) {
      return ValidatorResult(isValid: false, errors: e.fieldErrors);
    }
  }

  /// تسجيل الدخول
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.loginEndpoint,
      data: {
        'loginAttribute': 'email',
        'login': email,
        'password': password,
        'profile': true,
      },
    );

    final data = response.data as Map<String, dynamic>;

    final token = data['token'] as String? ?? '';
    if (token.isEmpty) {
      throw const ServerException('لم يتم الحصول على التوكن.');
    }

    UserModel? user;
    if (data.containsKey('profile') && data['profile'] is Map<String, dynamic>) {
      user = UserModel.fromJson(data['profile'] as Map<String, dynamic>);
    }

    return AuthResult(token: token, user: user);
  }

  /// حذف الحساب
  Future<void> deleteAccount() async {
    await _apiClient.delete(
      ApiConstants.deleteAccountEndpoint,
      data: {'confirm': 1},
    );
  }
}
