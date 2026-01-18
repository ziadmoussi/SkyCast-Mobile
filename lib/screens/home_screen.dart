import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../services/history_service.dart';
import '../services/city_image_service.dart';
import '../widgets/error_message.dart';
import '../widgets/weather_card.dart';
import '../theme/app_theme.dart';
import 'weather_details_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final WeatherService _weatherService = WeatherService();
  final HistoryService _historyService = HistoryService();
  final CityImageService _cityImageService = CityImageService();
  
  WeatherModel? _currentWeather;
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await _loadHistory();
    _loadDefaultWeather();
  }

  Future<void> _loadHistory() async {
    final history = await _historyService.getHistory();
    setState(() { _history = history; });
  }

  void _loadDefaultWeather() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_history.isNotEmpty) {
        _searchController.text = _history.first;
      } else {
        _searchController.text = 'Paris';
      }
      _searchWeather();
    });
  }

  Future<void> _searchWeather({String? cityName}) async {
    final query = cityName ?? _searchController.text.trim();
    if (query.isEmpty) return;
    
    if (cityName != null) {
      _searchController.text = cityName;
    }

    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      final weather = await _weatherService.getWeatherByCity(query);
      final imageUrl = _cityImageService.getReliableImageUrl(weather.cityName);
      
      final weatherWithImage = weather.copyWith(cityImageUrl: imageUrl);
      
      await _historyService.addToHistory(weather.cityName);
      await _loadHistory();

      setState(() { 
        _currentWeather = weatherWithImage; 
        _isLoading = false; 
      });
    } catch (e) {
      setState(() { _errorMessage = 'City not found'; _isLoading = false; });
    }
  }

  Future<void> _getCurrentLocation() async {
    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      // 1. Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled. Please enable them in settings.');
      }

      // 2. Check and request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied.');
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied. Please enable them in app settings.');
      }

      // 3. Get current position with timeout and high accuracy
      // Some emulators/devices hang on getCurrentPosition, so we add a timeout
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      final weather = await _weatherService.getWeatherByLocation(position.latitude, position.longitude);
      
      final imageUrl = _cityImageService.getReliableImageUrl(weather.cityName);
      final weatherWithImage = weather.copyWith(cityImageUrl: imageUrl);
      
      await _historyService.addToHistory(weather.cityName);
      await _loadHistory();

      setState(() { 
        _currentWeather = weatherWithImage; 
        _isLoading = false; 
      });
    } catch (e) {
      String message = 'Could not get location';
      if (e.toString().contains('disabled')) message = 'GPS de-activated';
      if (e.toString().contains('denied')) message = 'Permission refused';
      if (e.toString().contains('timeout')) message = 'Location timeout';
      
      setState(() { 
        _errorMessage = message; 
        _isLoading = false; 
      });
      
      // Optional: Show a snackbar for better feedback
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background: City Image or Aurora
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 1000),
            child: _currentWeather?.cityImageUrl != null
              ? Container(
                  key: ValueKey(_currentWeather!.cityImageUrl),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(_currentWeather!.cityImageUrl!),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withValues(alpha: 0.5),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                )
              : Container(
                  key: const ValueKey('default'),
                  decoration: AetherTheme.auroraBackground,
                ),
          ),
          
          // Subtle gradient overlay for better text readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.4),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: _isLoading 
                    ? const Center(child: CircularProgressIndicator(color: AetherTheme.accentCyan))
                    : _errorMessage != null
                      ? ErrorMessage(message: _errorMessage!, onRetry: () => _searchWeather())
                      : _buildContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'S K Y C A S T',
                    style: GoogleFonts.outfit(
                      color: AetherTheme.accentCyan,
                      letterSpacing: 4,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Weather Forecast',
                    style: GoogleFonts.outfit(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                ),
                child: IconButton(
                  icon: _isLoading && _searchController.text.isEmpty
                    ? const SizedBox(
                        width: 20, 
                        height: 20, 
                        child: CircularProgressIndicator(strokeWidth: 2, color: AetherTheme.accentCyan)
                      )
                    : const Icon(Icons.my_location, color: AetherTheme.accentCyan, size: 20),
                  onPressed: _isLoading ? null : _getCurrentLocation,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: TextField(
              controller: _searchController,
              onSubmitted: (_) => _searchWeather(),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                hintText: 'Search city...',
                hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
                border: InputBorder.none,
                icon: const Icon(Icons.search, color: AetherTheme.accentCyan, size: 22),
              ),
            ),
          ),
          if (_history.isNotEmpty) ...[
            const SizedBox(height: 15),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _history.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _searchWeather(cityName: _history[index]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white10),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _history[index],
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_currentWeather == null) return const SizedBox();
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          WeatherCard(weather: _currentWeather!),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: _actionBtn(
                    Icons.insights_rounded, 
                    'DETAILS', 
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => WeatherDetailsScreen(weather: _currentWeather!))),
                    AetherTheme.accentCyan,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _actionBtn(
                    Icons.map_rounded, 
                    'MAP VIEW', 
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => MapScreen(weather: _currentWeather!))),
                    AetherTheme.accentPurple,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label, VoidCallback onTap, Color accentColor) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accentColor.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: accentColor, size: 28),
              const SizedBox(height: 12),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
