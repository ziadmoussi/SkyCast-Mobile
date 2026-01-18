import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/weather_model.dart';
import '../theme/app_theme.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          const SizedBox(height: 40),
          // City Name
          Text(
            weather.cityName.toUpperCase(),
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 48,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 12),
          
          // Weather Description Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(
              color: AetherTheme.accentCyan.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AetherTheme.accentCyan.withValues(alpha: 0.4), width: 1.5),
            ),
            child: Text(
              weather.description.toUpperCase(),
              style: GoogleFonts.outfit(
                color: AetherTheme.accentCyan,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
          ),
          
          const SizedBox(height: 60),
          
          // Main Temperature Display
          Text(
            '${weather.temperature.toStringAsFixed(0)}°',
            style: GoogleFonts.outfit(
              fontSize: 180,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 0.8,
            ),
          ),
          
          const SizedBox(height: 80),
          
          // Refined Statistics Bar (Glassy look like screenshot)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(35),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem(Icons.water_drop, '${weather.humidity}%', 'HUMIDITY'),
                _divider(),
                _statItem(Icons.air, '${weather.windSpeed} km/h', 'WIND'),
                _divider(),
                _statItem(Icons.thermostat, '${weather.mainCondition}', 'FEELS'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.white.withValues(alpha: 0.1),
    );
  }

  Widget _statItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 28, color: AetherTheme.accentCyan),
        const SizedBox(height: 12),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 10,
            color: Colors.white.withValues(alpha: 0.6),
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
