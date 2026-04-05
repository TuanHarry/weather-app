import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// API Configuration
String openWeatherApiKey = dotenv.get('OPEN_WEATHER_API_KEY', fallback: '');

// App Colors
class AppColors {
  static const Color primary = Color(0xFF0058BB);
  static const Color accent = Color(0xFF6C9FFF);
  static const Color scaffoldBackground = Color(0xFFF7F6FB);
  static const Color cardBackground = Colors.white;
  static const Color textMain = Color(0xFF2D2E33);
  static const Color textSecondary = Color(0xFF5B5B60);
  static const Color gradientStart = Color(0xFF4A90E2);
  static const Color gradientEnd = Color(0xFF1B5E20); // Dynamic based on weather later
}

// Lottie Assets
class WeatherAnimations {
  static const String sunny = 'assets/animations/sunny.json';
  static const String cloudy = 'assets/animations/cloudy.json';
  static const String rainy = 'assets/animations/rainy.json';
  static const String snowy = 'assets/animations/snowy.json';
}
