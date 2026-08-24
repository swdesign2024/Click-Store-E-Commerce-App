import '../data/models/user_model.dart';

/// حالات المصادقة المركزية
enum AuthStatus { authenticated, unauthenticated, loading }

/// حالة المصادقة
class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? token;
  final String? errorMessage;
  final Map<String, String> fieldErrors;
  
  bool get isLoggedIn => status == AuthStatus.authenticated;

  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.user,
    this.token,
    this.errorMessage,
    this.fieldErrors = const {},
  });

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? token,
    String? errorMessage,
    Map<String, String>? fieldErrors,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      token: token ?? this.token,
      errorMessage: errorMessage,
      fieldErrors: fieldErrors ?? this.fieldErrors,
    );
  }

  /// حالة التحميل
  AuthState toLoading() => copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        fieldErrors: {},
      );

  /// حالة النجاح
  AuthState toAuthenticated({UserModel? user, String? token}) => copyWith(
        status: AuthStatus.authenticated,
        user: user,
        token: token,
        errorMessage: null,
        fieldErrors: {},
      );

  /// حالة فشل المصادقة / تسجيل الخروج
  AuthState toUnauthenticated({String? errorMessage}) => copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
        token: null,
        errorMessage: errorMessage,
        fieldErrors: {},
      );

  /// حالة الخطأ (مع بقاء الحالة الحالية)
  AuthState toError(String message, {Map<String, String>? fieldErrors}) =>
      copyWith(
        errorMessage: message,
        fieldErrors: fieldErrors ?? {},
      );

  /// إعادة التعيين
  static const AuthState reset = AuthState();
}
