import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/weather_model.dart';
import '../theme/app_theme.dart';

class MapScreen extends StatelessWidget {
  final WeatherModel weather;

  const MapScreen({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final location = LatLng(weather.latitude, weather.longitude);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(weather.cityName.toUpperCase()),
      ),
      body: Stack(
        children: [
          // Carte OpenStreetMap avec un style sombre/nuit
          FlutterMap(
            options: MapOptions(
              initialCenter: location,
              initialZoom: 12.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'com.example.weather_app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: location,
                    width: 80,
                    height: 80,
                    child: const Icon(
                      Icons.location_on,
                      color: AetherTheme.accentCyan,
                      size: 45,
                      shadows: [
                        Shadow(blurRadius: 20, color: AetherTheme.accentCyan),
                        Shadow(blurRadius: 40, color: AetherTheme.accentCyan),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          // Infos météo flottantes
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: AetherTheme.glassDecoration(opacity: 0.1),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AetherTheme.accentCyan.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Image.network(weather.iconUrl, width: 50),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          weather.cityName,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${weather.temperature.toStringAsFixed(1)}°C • ${weather.description}',
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AetherTheme.accentCyan.withValues(alpha: 0.1),
                    ),
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
