// ═══════════════════════════════════════════════════════════════════════════════
// RAKT-CONNECT MOBILE API CONFIGURATION
// Configurable Gateway endpoint supporting Emulator, Physical Device, and Production
// ═══════════════════════════════════════════════════════════════════════════════

class ApiConfig {
  // Allow overriding via Flutter compile-time define:
  // flutter run --dart-define=API_URL=https://api.raktconnect.org
  static const String _envUrl = String.fromEnvironment('API_URL');

  // Dynamic user override (can be changed in settings)
  static String? _customBaseUrl;

  /// Returns the active API Gateway base URL
  static String get baseUrl {
    if (_customBaseUrl != null && _customBaseUrl!.isNotEmpty) {
      return _customBaseUrl!;
    }

    if (_envUrl.isNotEmpty) {
      return _envUrl;
    }

    // Default to hosted Render API Gateway
    return 'https://rakt-connect.onrender.com';
  }

  /// Sets custom API base URL for physical phone testing (e.g. http://192.168.1.50:3001)
  static void setCustomBaseUrl(String url) {
    _customBaseUrl = url.trim().replaceAll(RegExp(r'/+$'), '');
  }

  /// Alias for setCustomBaseUrl
  static void setBaseUrl(String url) => setCustomBaseUrl(url);

  /// Reset to platform default
  static void resetDefault() {
    _customBaseUrl = null;
  }

  /// Alias for resetDefault
  static void resetToDefault() => resetDefault();

  /// Check if active endpoint uses secure TLS/HTTPS
  static bool get isHttps => baseUrl.startsWith('https://');
}
