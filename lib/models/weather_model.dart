/// Modèle de données pour les informations météorologiques
/// 
/// Cette classe représente les données météo récupérées depuis l'API OpenWeatherMap
class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String mainCondition;
  final int humidity;
  final double windSpeed;
  final double latitude;
  final double longitude;
  final String iconCode;
  final String? cityImageUrl;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.mainCondition,
    required this.humidity,
    required this.windSpeed,
    required this.latitude,
    required this.longitude,
    required this.iconCode,
    this.cityImageUrl,
  });

  WeatherModel copyWith({String? cityImageUrl}) {
    return WeatherModel(
      cityName: cityName,
      temperature: temperature,
      description: description,
      mainCondition: mainCondition,
      humidity: humidity,
      windSpeed: windSpeed,
      latitude: latitude,
      longitude: longitude,
      iconCode: iconCode,
      cityImageUrl: cityImageUrl ?? this.cityImageUrl,
    );
  }

  /// Constructeur depuis un JSON (réponse de l'API OpenWeatherMap)
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? 'Inconnu',
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      mainCondition: json['weather'][0]['main'] ?? '',
      humidity: json['main']['humidity'] ?? 0,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      latitude: (json['coord']['lat'] as num).toDouble(),
      longitude: (json['coord']['lon'] as num).toDouble(),
      iconCode: json['weather'][0]['icon'] ?? '01d',
    );
  }

  /// Convertir en Map pour faciliter le passage entre écrans
  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'temperature': temperature,
      'description': description,
      'mainCondition': mainCondition,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'latitude': latitude,
      'longitude': longitude,
      'iconCode': iconCode,
    };
  }

  /// Obtenir l'URL de l'icône météo
  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@2x.png';
}

