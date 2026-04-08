import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Acceso seguro a variables de entorno.
/// Si el .env no carga, usa los valores por defecto.
class EnvConfig {
  EnvConfig._();

  static String get apiUrl {
    try {
      return dotenv.env['API_URL'] ?? 'https://api.delive-ry.com/v1';
    } catch (_) {
      return 'https://api.delive-ry.com/v1';
    }
  }

  static String get appName {
    try {
      return dotenv.env['APP_NAME'] ?? 'Foodgo';
    } catch (_) {
      return 'Foodgo';
    }
  }

  static String get appEnv {
    try {
      return dotenv.env['APP_ENV'] ?? 'production';
    } catch (_) {
      return 'production';
    }
  }

  static bool get isDev => appEnv == 'development';
}