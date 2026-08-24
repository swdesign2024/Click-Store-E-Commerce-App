import 'package:connectivity_plus/connectivity_plus.dart';

/// فحص حالة الاتصال بالإنترنت
class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  /// التحقق من وجود اتصال بالإنترنت
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  /// مراقبة تغيرات الاتصال
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged;
}
