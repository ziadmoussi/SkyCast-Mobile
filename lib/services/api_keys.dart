
class ApiKeys {

  static const String openWeatherMapKey = '1be2f2eeb1ef7fcaae23d0df9a305de3';
  

  static const String googleMapsKey = 'VOTRE_CLE_GOOGLE_MAPS_ICI';
  

  static bool get isWeatherKeyConfigured {
    return openWeatherMapKey != 'VOTRE_CLE_OPENWEATHERMAP_ICI' && openWeatherMapKey.isNotEmpty;
  }


  static bool get isGoogleMapsKeyConfigured {
    return googleMapsKey != 'VOTRE_CLE_GOOGLE_MAPS_ICI' && googleMapsKey.isNotEmpty;
  }


  static bool get areKeysConfigured => isWeatherKeyConfigured && isGoogleMapsKeyConfigured;
}

