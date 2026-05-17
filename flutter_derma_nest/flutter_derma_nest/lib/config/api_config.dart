import 'dart:io' show Platform;

/// API base URL for the DermaNest backend.
///
/// Override at build time: `flutter run --dart-define=API_HOST=192.168.1.95`
/// - Android emulator default: 10.0.2.2 (maps to host localhost)
/// - iOS simulator / desktop: localhost
class ApiConfig {
  static const String _envHost = String.fromEnvironment('API_HOST');
  static const int port = 5000;

  static String get baseUrl {
    if (_envHost.isNotEmpty) {
      return 'http://$_envHost:$port';
    }
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:$port';
    }
    return 'http://localhost:$port';
  }

  static String get authBase => '$baseUrl/api/auth';
  static String get skinBase => '$baseUrl/api/skin';
}
