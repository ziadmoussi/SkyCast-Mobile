import 'dart:math';

class CityImageService {
  // Predefined high-quality city images for a premium experience
  static const Map<String, String> _cityImageMap = {
    'new york': 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?auto=format&fit=crop&q=80&w=1200',
    'paris': 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&q=80&w=1200',
    'london': 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?auto=format&fit=crop&q=80&w=1200',
    'tokyo': 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?auto=format&fit=crop&q=80&w=1200',
    'dubai': 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?auto=format&fit=crop&q=80&w=1200',
    'sydney': 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?auto=format&fit=crop&q=80&w=1200',
    'berlin': 'https://images.unsplash.com/photo-1560969184-10fe8719e047?auto=format&fit=crop&q=80&w=1200',
    'rome': 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&q=80&w=1200',
    'barcelona': 'https://images.unsplash.com/photo-1583422409516-2919d16f8698?auto=format&fit=crop&q=80&w=1200',
    'mountain view': 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&q=80&w=1200',
  };

  // Fallback high-quality city landscapes
  static const List<String> _genericCityImages = [
    'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?auto=format&fit=crop&q=80&w=1200', // Modern City
    'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?auto=format&fit=crop&q=80&w=1200', // Architecture
    'https://images.unsplash.com/photo-1514565131-0ce0b91d29ef?auto=format&fit=crop&q=80&w=1200', // City Skyline
    'https://images.unsplash.com/photo-1480714378408-67cf0d13bc1b?auto=format&fit=crop&q=80&w=1200', // Urban
  ];

  /// Returns a high-quality city image URL.
  String getReliableImageUrl(String cityName) {
    final normalizedCity = cityName.toLowerCase().trim();
    
    // 1. Check if we have a specific high-quality photo for this city
    if (_cityImageMap.containsKey(normalizedCity)) {
      return _cityImageMap[normalizedCity]!;
    }

    // 2. Try to use a keyword-based service (LoremFlickr is quite reliable for this)
    // We add 'city,landscape' keywords to ensure it looks like a background
    return 'https://loremflickr.com/1080/1920/${Uri.encodeComponent(cityName)},city,landscape/all';
  }

  /// Get a random high-quality fallback image
  String getRandomFallback() {
    return _genericCityImages[Random().nextInt(_genericCityImages.length)];
  }
}
