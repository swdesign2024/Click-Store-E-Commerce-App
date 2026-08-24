import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/network_info.dart';
import '../../../core/storage/secure_storage.dart';
import '../data/services/auth_service.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;
  final SecureStorageService _storage;
  final NetworkInfo _networkInfo;

  /// منع الإرسال المتكرر
  bool _isProcessing = false;

  /// Timer لـ debounce الـ validator
  Timer? _validatorDebounce;

  AuthNotifier({
    AuthService? authService,
    SecureStorageService? storage,
    NetworkInfo? networkInfo,
  })  : _authService = authService ?? AuthService(),
        _storage = storage ?? SecureStorageService(),
        _networkInfo = networkInfo ?? NetworkInfo(),
        super(const AuthState());

  // ==========================================
  // تسجيل الدخول
  // ==========================================
  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (_isProcessing) return;
    _isProcessing = true;

    state = state.toLoading();

    // فحص الإنترنت
    if (!await _networkInfo.isConnected) {
      state = state.toError('لا يوجد اتصال بالإنترنت.');
      _isProcessing = false;
      return;
    }

    try {
      final result = await _authService.login(
        email: email,
        password: password,
      );

      // حفظ التوكن
      await _storage.saveToken(result.token);
      if (result.user != null) {
        await _storage.saveUserId(result.user!.id.toString());
      }

      state = state.toAuthenticated(user: result.user, token: result.token);
    } on ValidationException catch (e) {
      state = state.toError(
        e.message,
        fieldErrors: e.fieldErrors.map((k, v) => MapEntry(k, v.first)),
      );
    } on AuthException catch (e) {
      state = state.toError(e.message);
    } on NetworkException catch (e) {
      state = state.toError(e.message);
    } on ServerException catch (e) {
      if (e.statusCode != null && e.statusCode! >= 500) {
        state = state.toError('نواجه مشكلة حالياً. يرجى المحاولة لاحقاً.');
      } else {
        state = state.toError(e.message);
      }
    } catch (_) {
      state = state.toError('حدث خطأ غير متوقع.');
    } finally {
      _isProcessing = false;
    }
  }

  // ==========================================
  // تسجيل حساب جديد
  // ==========================================
  Future<void> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (_isProcessing) return;
    _isProcessing = true;

    state = state.toLoading();

    if (!await _networkInfo.isConnected) {
      state = state.toError('لا يوجد اتصال بالإنترنت.');
      _isProcessing = false;
      return;
    }

    try {
      final result = await _authService.register(
        name: name,
        email: email,
        mobile: mobile,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      await _storage.saveToken(result.token);
      if (result.user != null) {
        await _storage.saveUserId(result.user!.id.toString());
      }

      state = state.toAuthenticated(user: result.user, token: result.token);
    } on ValidationException catch (e) {
      state = state.toError(
        e.message,
        fieldErrors: e.fieldErrors.map((k, v) => MapEntry(k, v.first)),
      );
    } on NetworkException catch (e) {
      state = state.toError(e.message);
    } on ServerException catch (e) {
      if (e.statusCode != null && e.statusCode! >= 500) {
        state = state.toError('نواجه مشكلة حالياً. يرجى المحاولة لاحقاً.');
      } else {
        state = state.toError(e.message);
      }
    } catch (_) {
      state = state.toError('حدث خطأ غير متوقع.');
    } finally {
      _isProcessing = false;
    }
  }

  // ==========================================
  // التحقق المسبق (مع debounce)
  // ==========================================
  void validateField({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String passwordConfirmation,
  }) {
    _validatorDebounce?.cancel();
    _validatorDebounce = Timer(const Duration(milliseconds: 600), () async {
      if (!await _networkInfo.isConnected) return;

      try {
        final result = await _authService.registerValidator(
          name: name,
          email: email,
          mobile: mobile,
          password: password,
          passwordConfirmation: passwordConfirmation,
        );

        if (!result.isValid) {
          final fieldErrors = result.errors.map((k, v) => MapEntry(k, v.first));
          state = state.copyWith(fieldErrors: fieldErrors);
        } else {
          state = state.copyWith(fieldErrors: {});
        }
      } catch (_) {
        // تجاهل أخطاء validator الصامتة
      }
    });
  }

  // ==========================================
  // حذف الحساب
  // ==========================================
  Future<bool> deleteAccount() async {
    if (_isProcessing) return false;
    _isProcessing = true;

    state = state.toLoading();

    try {
      await _authService.deleteAccount();
      state = state.toUnauthenticated();
      return true;
    } catch (e) {
      state = state.toError('فشل حذف الحساب. يرجى المحاولة لاحقاً.');
      return false;
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> logout() async {
    await _storage.clearAll();
    state = state.toUnauthenticated();
  }

  // ==========================================
  // فحص الجلسة عند فتح التطبيق (Session Setup)
  // ==========================================
  Future<void> initializeAuth() async {
    final token = await _storage.getToken();
    if (token != null && token.isNotEmpty) {
      // هنا يمكن استدعاء API الـ Profile للحصول على أحدث البيانات إذا لزم الأمر
      // حالياً نفترض صحة التوكن وندخل كمسجل
      state = state.toAuthenticated(token: token);
    } else {
      state = state.toUnauthenticated();
    }
  }

  /// مسح حالة الخطأ
  void clearError() {
    state = state.copyWith(
      errorMessage: null,
      fieldErrors: {},
    );
  }

  @override
  void dispose() {
    _validatorDebounce?.cancel();
    super.dispose();
  }
}

// === Provider ===
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
