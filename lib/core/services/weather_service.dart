import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/weather_model.dart';
import '../api_keys.dart';

class WeatherService {
  final String baseUrl = "https://api.openweathermap.org/data/2.5/weather";

  Future<WeatherModel> getWeatherByCity(String city) async {
    final url = Uri.parse(
        "$baseUrl?q=$city&appid=${ApiKeys.openWeatherKey}&units=metric");

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Failed to load weather for $city");
    }

    return WeatherModel.fromJson(jsonDecode(res.body));
  }

  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final url = Uri.parse(
        "$baseUrl?lat=$lat&lon=$lon&appid=${ApiKeys.openWeatherKey}&units=metric");

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Failed to load weather for GPS position");
    }

    return WeatherModel.fromJson(jsonDecode(res.body));
  }
}
