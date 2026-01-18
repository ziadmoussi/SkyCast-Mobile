import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  static const String _key = 'search_history';
  static const int _maxItems = 5;

  Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  Future<void> addToHistory(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_key) ?? [];
    
    // Remove if already exists to move it to the front
    history.removeWhere((item) => item.toLowerCase() == cityName.toLowerCase());
    
    // Add to front
    history.insert(0, cityName);
    
    // Limit size
    if (history.length > _maxItems) {
      history = history.sublist(0, _maxItems);
    }
    
    await prefs.setStringList(_key, history);
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
