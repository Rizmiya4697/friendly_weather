import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/providers/weather_provider.dart';
import '../../core/services/weather_service.dart';
import '../city_detail/city_weather_screen.dart';

class FavoritesScreen extends StatelessWidget {
  static const routeName = '/favorites';

  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Cities')),
      body: provider.favoriteCities.isEmpty
          ? const Center(
              child: Text(
                'No favourite cities added yet.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: provider.favoriteCities.length,
              itemBuilder: (context, index) {
                final city = provider.favoriteCities[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(city),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        provider.removeFavorite(city);
                      },
                    ),
                    onTap: () async {
                      final weather =
                          await WeatherService().getWeatherByCity(city);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CityWeatherScreen(weather: weather),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
