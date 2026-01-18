import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import 'api_keys.dart';

/// Service pour récupérer les données météorologiques depuis l'API OpenWeatherMap
/// 
/// Ce service gère les appels HTTP et la conversion des données JSON
class WeatherService {
  // URL de base de l'API OpenWeatherMap
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  
  /// Récupère les données météo pour une ville donnée
  /// 
  /// [cityName] : Le nom de la ville à rechercher
  /// 
  /// Retourne un [WeatherModel] si la requête réussit
  /// Lance une exception si la ville n'est pas trouvée ou en cas d'erreur réseau
  Future<WeatherModel> getWeatherByCity(String cityName) async {
    // Vérifier que la clé API est configurée
    if (!ApiKeys.isWeatherKeyConfigured) {
      throw Exception('La clé OpenWeatherMap n\'est pas configurée dans lib/services/api_keys.dart');
    }

    // Construire l'URL avec les paramètres
    final uri = Uri.parse(
      '$baseUrl?q=$cityName&appid=${ApiKeys.openWeatherMapKey}&units=metric&lang=fr',
    );

    try {
      // Effectuer la requête HTTP
      final response = await http.get(uri);

      // Vérifier le code de statut
      if (response.statusCode == 200) {
        // Décoder le JSON et créer le modèle
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return WeatherModel.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        // Ville non trouvée
        throw Exception('Ville non trouvée. Veuillez vérifier le nom de la ville.');
      } else if (response.statusCode == 401) {
        // Clé API invalide
        throw Exception('Clé API invalide. Veuillez vérifier votre clé OpenWeatherMap.');
      } else {
        // Autre erreur
        throw Exception('Erreur lors de la récupération des données: ${response.statusCode}');
      }
    } on http.ClientException {
      // Erreur réseau
      throw Exception('Erreur de connexion. Vérifiez votre connexion internet.');
    } catch (e) {
      // Autre erreur
      throw Exception('Erreur: ${e.toString()}');
    }
  }

  /// Récupère les données météo pour des coordonnées géographiques
  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    if (!ApiKeys.isWeatherKeyConfigured) {
      throw Exception('La clé OpenWeatherMap n\'est pas configurée.');
    }

    final uri = Uri.parse(
      '$baseUrl?lat=$lat&lon=$lon&appid=${ApiKeys.openWeatherMapKey}&units=metric&lang=fr',
    );

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return WeatherModel.fromJson(jsonData);
      } else {
        throw Exception('Erreur lors de la récupération des données: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur: ${e.toString()}');
    }
  }
}

