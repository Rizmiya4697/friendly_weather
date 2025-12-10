import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/services/weather_service.dart';
import 'core/providers/weather_provider.dart';
import 'features/splash/splash_screen.dart';
import 'features/home/home_screen.dart';
import 'features/favorites/favorites_screen.dart';
import 'features/about/about_screen.dart';

void main() {
  runApp(const FriendlyWeatherApp());
}

class FriendlyWeatherApp extends StatelessWidget {
  const FriendlyWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          // FIX: WeatherProvider needs 1 argument: WeatherService()
          create: (_) {
            final provider = WeatherProvider(WeatherService());
            provider.loadFavorites();         // load saved favorites on startup
            provider.fetchWeatherForCurrentLocation(); // load location weather
            return provider;
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Friendly Weather',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          FavoritesScreen.routeName: (_) => const FavoritesScreen(),
          AboutScreen.routeName: (_) => const AboutScreen(),
        },
      ),
    );
  }
}
