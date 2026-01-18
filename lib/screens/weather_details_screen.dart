import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/weather_model.dart';
import '../theme/app_theme.dart';

class WeatherDetailsScreen extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDetailsScreen({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(weather.cityName.toUpperCase()),
      ),
      body: Stack(
        children: [
          // Background Image
          weather.cityImageUrl != null
            ? Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(weather.cityImageUrl!),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withValues(alpha: 0.6),
                      BlendMode.darken,
                    ),
                  ),
                ),
              )
            : Container(decoration: AetherTheme.auroraBackground),
          
          // Blur effect for details screen
          if (weather.cityImageUrl != null)
            Container(
              color: Colors.black.withValues(alpha: 0.3),
            ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildMainStat(),
                const SizedBox(height: 30),
                _buildBentoGrid(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainStat() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: AetherTheme.glassDecoration(opacity: 0.1),
      child: Column(
        children: [
          Hero(
            tag: 'weatherIcon',
            child: Image.network(weather.iconUrl, width: 120),
          ),
          Text(
            '${weather.temperature.toStringAsFixed(1)}°',
            style: GoogleFonts.outfit(
              fontSize: 64,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            weather.description.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 16,
              color: AetherTheme.accentCyan,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1,
      children: [
        _bentoBox('FEELS LIKE', '${weather.temperature.toStringAsFixed(1)}°', Icons.thermostat, Colors.orangeAccent),
        _bentoBox('HUMIDITY', '${weather.humidity}%', Icons.water_drop, Colors.blueAccent),
        _bentoBox('WIND SPEED', '${weather.windSpeed} km/h', Icons.air, Colors.tealAccent),
        _bentoBox('CONDITION', weather.mainCondition, Icons.cloud_queue, AetherTheme.accentCyan),
        _bentoBox('LATITUDE', weather.latitude.toStringAsFixed(2), Icons.map_outlined, AetherTheme.accentPurple),
        _bentoBox('LONGITUDE', weather.longitude.toStringAsFixed(2), Icons.explore_outlined, Colors.redAccent),
      ],
    );
  }

  Widget _bentoBox(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AetherTheme.glassDecoration(opacity: 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: Colors.white38,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
