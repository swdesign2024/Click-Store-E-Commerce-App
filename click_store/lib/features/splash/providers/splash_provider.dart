import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/storage/secure_storage.dart';

// === State ===
enum SplashStatus { initial, checking, firstLaunch, notFirstLaunch, hasSession }

// === Notifier ===
class SplashNotifier extends StateNotifier<SplashStatus> {
  static const String _isFirstLaunchKey = 'isFirstLaunch';
  final SecureStorageService _storage;

  SplashNotifier({SecureStorageService? storage})
      : _storage = storage ?? SecureStorageService(),
        super(SplashStatus.initial);

  /// التحقق مما إذا كانت هذه أول مرة يفتح فيها التطبيق + فحص التوكن
  Future<void> checkFirstLaunch() async {
    state = SplashStatus.checking;

    try {
      final prefs = await SharedPreferences.getInstance();
      final isFirstLaunch = prefs.getBool(_isFirstLaunchKey) ?? true;

      if (isFirstLaunch) {
        state = SplashStatus.firstLaunch;
      } else {
        // فحص التوكن - هل المستخدم مسجل دخول؟
        final hasToken = await _storage.hasToken();
        if (hasToken) {
          state = SplashStatus.hasSession;
        } else {
          state = SplashStatus.notFirstLaunch;
        }
      }
    } catch (_) {
      state = SplashStatus.firstLaunch;
    }
  }

  /// تسجيل أن المستخدم رأى الـ Splash
  Future<void> markSplashSeen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_isFirstLaunchKey, false);
    } catch (_) {
      // تجاهل الأخطاء
    }
  }
}

// === Provider ===
final splashProvider =
    StateNotifierProvider.autoDispose<SplashNotifier, SplashStatus>(
  (ref) => SplashNotifier(),
);
