import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service;

  WeatherProvider(this._service);

  // ---------------------
  // CITY WEATHER
  // ---------------------
  WeatherModel? _currentWeather;
  WeatherModel? get currentWeather => _currentWeather;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // ---------------------
  // LOCATION WEATHER
  // ---------------------
  WeatherModel? _locationWeather;
  WeatherModel? get locationWeather => _locationWeather;

  bool _isLoadingLocation = false;
  bool get isLoadingLocation => _isLoadingLocation;

  String? _locationError;
  String? get locationError => _locationError;

  // ---------------------
  // FAVORITE CITIES
  // ---------------------
  List<String> _favoriteCities = [];
  List<String> get favoriteCities => _favoriteCities;

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteCities = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  Future<void> addFavorite(String city) async {
    if (!_favoriteCities.contains(city)) {
      _favoriteCities.add(city);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('favorites', _favoriteCities);
      notifyListeners();
    }
  }

  Future<void> removeFavorite(String city) async {
    _favoriteCities.remove(city);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', _favoriteCities);
    notifyListeners();
  }

  // ---------------------
  // FETCH WEATHER BY CITY
  // ---------------------
  Future<void> fetchWeatherForCity(String city) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentWeather = await _service.getWeatherByCity(city);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  // -------------------------------
  // CURRENT LOCATION WEATHER
  // -------------------------------
  Future<void> fetchWeatherForCurrentLocation() async {
    _isLoadingLocation = true;
    _locationError = null;
    notifyListeners();

    try {
      final pos = await _determinePosition();
      _locationWeather =
          await _service.getWeatherByLocation(pos.latitude, pos.longitude);
    } catch (e) {
      _locationError = e.toString();
    }

    _isLoadingLocation = false;
    notifyListeners();
  }

  // -------------------------------
  // LOCATION PERMISSION HANDLING
  // -------------------------------
  Future<Position> _determinePosition() async {
    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) throw Exception('Location services are disabled');

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied');
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
