import 'package:flutter/material.dart';
import '../data/models/weather_model.dart';
import '../data/models/forecast_model.dart';
import '../data/services/weather_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WeatherViewModel extends ChangeNotifier {
  Weather? weather;
  List<Forecast> forecast = [];
  bool isLoading = false;

  // ✅ Favorites store city names only
  List<String> favorites = [];

  final WeatherService _service = WeatherService();

  WeatherViewModel() {
    loadFavorites();
  }

  // ================= WEATHER =================

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    notifyListeners();

    final data = await _service.getCurrentWeather(city);
    weather = Weather.fromJson(data);
    forecast = await _service.getForecast(city);

    isLoading = false;
    notifyListeners();
  }

  // ================= FAVORITES =================

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    favorites = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  Future<void> addFavorite(String city) async {
    if (!favorites.contains(city)) {
      favorites.add(city);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('favorites', favorites);
      notifyListeners();
    }
  }

  Future<void> deleteFavorite(String city) async {
    favorites.remove(city);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', favorites);
    notifyListeners();
  }

  // ✅ Used by HomeScreen & SearchScreen
  bool isFavorite(String city) {
    return favorites.contains(city);
  }

  // ✅ Star icon toggle
  Future<void> toggleFavorite(String city) async {
    if (isFavorite(city)) {
      await deleteFavorite(city);
    } else {
      await addFavorite(city);
    }
  }

  // ================= ALERTS =================

  String? getWeatherAlert() {
    if (weather == null) return null;

    if (weather!.temperature > 35) {
      return "Heat Alert! Stay hydrated.";
    }

    if (weather!.temperature < 5) {
      return "Cold Alert! Wear warm clothes.";
    }

    return null;
  }

  // ================= FILTER =================

  List<String> filterFavoritesByRegion(String keyword) {
    return favorites
        .where(
          (city) => city.toLowerCase().contains(keyword.toLowerCase()),
        )
        .toList();
  }
}
