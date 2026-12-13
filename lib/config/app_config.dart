import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Central configuration loaded from `.env` (gitignored — never committed).
///
/// All secrets/API identifiers live in `.env` at the project root. Call
/// [AppConfig.load] once in `main()` before initializing Firebase or any
/// service that needs these values.
class AppConfig {
  /// Load `.env` from the project root.
  static Future<void> load({String fileName = '.env'}) async {
    await dotenv.load(fileName: fileName);
  }

  static String _required(String key) {
    final value = dotenv.env[key];
    if (value == null || value.isEmpty) {
      throw StateError(
        'Missing required environment variable "$key". '
        'Copy .env.example to .env and fill in your real values.',
      );
    }
    return value;
  }

  static String? _optional(String key) => dotenv.env[key];

  // ---------------- Firebase (Android) ----------------
  static String get firebaseApiKey => _required('FIREBASE_API_KEY');
  static String get firebaseAppId => _required('FIREBASE_APP_ID');
  static String get firebaseMessagingSenderId =>
      _required('FIREBASE_MESSAGING_SENDER_ID');
  static String get firebaseProjectId => _required('FIREBASE_PROJECT_ID');
  static String get firebaseAuthDomain => _required('FIREBASE_AUTH_DOMAIN');
  static String get firebaseStorageBucket => _required('FIREBASE_STORAGE_BUCKET');

  // ---------------- Firebase (Web) ----------------
  static String get firebaseWebApiKey => _required('FIREBASE_WEB_API_KEY');
  static String get firebaseWebAppId => _required('FIREBASE_WEB_APP_ID');
  static String get firebaseWebMessagingSenderId =>
      _required('FIREBASE_WEB_MESSAGING_SENDER_ID');
  static String? get firebaseMeasurementId =>
      _optional('FIREBASE_MEASUREMENT_ID');

  // ---------------- Blockchain ----------------
  static bool get blockchainEnabled =>
      (_optional('BLOCKCHAIN_ENABLED') ?? 'true') == 'true';
  static String get blockchainRpcUrl => _optional('BLOCKCHAIN_RPC_URL') ?? '';
}
