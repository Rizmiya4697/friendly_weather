import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/providers/weather_provider.dart';
import '../../core/data/sri_lanka_cities.dart';
import '../city_detail/city_weather_screen.dart';
import '../favorites/favorites_screen.dart';
import '../about/about_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedCity;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<WeatherProvider>(context, listen: false);

      provider.loadFavorites();
      provider.fetchWeatherForCurrentLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFE7F0FF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1565C0),
        title: const Text(
          "Friendly Weather",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_outline, color: Colors.white),
            onPressed: () =>
                Navigator.pushNamed(context, FavoritesScreen.routeName),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () =>
                Navigator.pushNamed(context, AboutScreen.routeName),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildLocationWeather(provider),

            const SizedBox(height: 25),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select a City",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blue.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: const Text("Choose City"),
                  value: _selectedCity,
                  isExpanded: true,
                  items: sriLankaCities
                      .map(
                        (city) =>
                            DropdownMenuItem(value: city, child: Text(city)),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedCity = value);
                    if (value != null) {
                      provider.fetchWeatherForCity(value);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            // CITY WEATHER
            _buildSelectedCityWeather(provider),

            const SizedBox(height: 20),

            // BOTH BUTTONS HERE
            if (provider.currentWeather != null) ...[
              // ⭐ ADD TO FAVORITES BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(
                    provider.favoriteCities.contains(
                          provider.currentWeather!.cityName,
                        )
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "Add to Favorites",
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    final city = provider.currentWeather!.cityName;

                    if (provider.favoriteCities.contains(city)) {
                      provider.removeFavorite(city);
                    } else {
                      provider.addFavorite(city);
                    }
                  },
                ),
              ),

              const SizedBox(height: 12),

              // 🔍 VIEW DETAILS BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade900,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    final w = provider.currentWeather!;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CityWeatherScreen(weather: w),
                      ),
                    );
                  },
                  child: const Text(
                    "View Details",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ------------------ CURRENT LOCATION WEATHER CARD ------------------

  Widget _buildLocationWeather(WeatherProvider provider) {
    if (provider.isLoadingLocation) {
      return const CircularProgressIndicator();
    }

    if (provider.locationError != null) {
      return _errorCard(provider.locationError!);
    }

    final w = provider.locationWeather;
    if (w == null) return Container();

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF42A5F5), Color(0xFF1976D2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.blue.withOpacity(0.25), blurRadius: 12),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Current Location",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            w.cityName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "${w.temperature.toStringAsFixed(1)}°C",
            style: const TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            w.description,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }

  // ------------------ SELECTED CITY WEATHER CARD ------------------

  Widget _buildSelectedCityWeather(WeatherProvider provider) {
    if (provider.isLoading) {
      return const CircularProgressIndicator();
    }

    if (provider.error != null) {
      return _errorCard(provider.error!);
    }

    final w = provider.currentWeather;
    if (w == null) {
      return const Text(
        "Select a city to view weather",
        style: TextStyle(fontSize: 16),
      );
    }

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.blue.withOpacity(0.2), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Text(
            w.cityName,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "${w.temperature.toStringAsFixed(1)}°C",
            style: TextStyle(
              fontSize: 38,
              color: Colors.blue.shade900,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            w.description,
            style: TextStyle(fontSize: 18, color: Colors.blue.shade700),
          ),
        ],
      ),
    );
  }

  // ------------------ ERROR CARD ------------------

  Widget _errorCard(String msg) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        msg,
        style: const TextStyle(color: Colors.red, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }
}
