import 'package:flutter/material.dart';
import '../../core/models/weather_model.dart';

class CityWeatherScreen extends StatelessWidget {
  final WeatherModel weather;

  const CityWeatherScreen({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F1E9),
        elevation: 0,
        title: Text(
          'Currently in ${weather.cityName}',
          style: const TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Big title area like first screenshot
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.05),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Currently in',
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    weather.cityName.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.thermostat),
                      const SizedBox(width: 4),
                      Text('${weather.temperature.toStringAsFixed(1)}°C'),
                      const SizedBox(width: 16),
                      const Icon(Icons.cloud_outlined),
                      const SizedBox(width: 4),
                      Text(weather.description),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Detail card like your screenshot
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.05),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _detailRow(Icons.thermostat, 'Temperature',
                      '${weather.temperature.toStringAsFixed(1)}°C'),
                  const Divider(),
                  _detailRow(
                      Icons.cloud, 'Weather', weather.description),
                  const Divider(),
                  _detailRow(Icons.opacity, 'Humidity',
                      '${weather.humidity}%'),
                  const Divider(),
                  _detailRow(Icons.air, 'Wind Speed',
                      '${weather.windSpeed.toStringAsFixed(1)} m/s'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    );
  }
}
