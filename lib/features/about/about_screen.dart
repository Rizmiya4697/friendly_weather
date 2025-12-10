import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  static const routeName = '/about';

  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Friendly Weather',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'This mobile application shows real-time weather information '
              'for selected cities using the OpenWeatherMap API.',
            ),
            SizedBox(height: 16),
            Text('Developed by: M M F Rizmiya'),
            Text('Student ID: E240680'),
          ],
        ),
      ),
    );
  }
}
