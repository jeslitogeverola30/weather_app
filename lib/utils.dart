import 'package:flutter/material.dart';

IconData getWeatherIcon(String c) {
  switch (c.toLowerCase()) {
    case 'sunny':
      return Icons.wb_sunny;
    case 'cloudy':
      return Icons.cloud;
    case 'rainy':
      return Icons.umbrella;
    case 'partly cloudy':
      return Icons.cloud_queue;
    default:
      return Icons.wb_cloudy;
  }
}

Color getWeatherColor(String c) {
  switch (c.toLowerCase()) {
    case 'sunny':
      return Color(0xFFFFB74D);
    case 'cloudy':
      return Color(0xFF90A4AE);
    case 'rainy':
      return Color(0xFF5E92F3);
    case 'partly cloudy':
      return Color(0xFF81D4FA);
    default:
      return Color(0xFFB0BEC5);
  }
}
