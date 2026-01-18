import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiKeys {
  static String get openWeatherMapKey => dotenv.get('OPENWEATHER_API_KEY', fallback: '');
  static String get googleMapsKey => dotenv.get('GOOGLE_MAPS_API_KEY', fallback: '');

  static bool get isWeatherKeyConfigured {
    return openWeatherMapKey.isNotEmpty && openWeatherMapKey != 'VOTRE_CLE_OPENWEATHERMAP_ICI';
  }

  static bool get isGoogleMapsKeyConfigured {
    return googleMapsKey.isNotEmpty && googleMapsKey != 'VOTRE_CLE_GOOGLE_MAPS_ICI';
  }

  static bool get areKeysConfigured => isWeatherKeyConfigured && isGoogleMapsKeyConfigured;
}

