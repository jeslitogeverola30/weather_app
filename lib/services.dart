import 'dart:math';
import 'models.dart';

class WeatherService {
  final _random = Random();
  Future<List<CityWeather>> fetchAllCities() async {
    await Future.delayed(Duration(milliseconds: 800 + _random.nextInt(1000)));
    if (_random.nextInt(10) == 0)
      throw Exception('Network error: Unable to fetch weather');
    return [
      _createWeather('Mati City', 'Davao Oriental', 32, 'Sunny'),
      _createWeather('Davao City', 'Davao del Sur', 28, 'Cloudy'),
      _createWeather('Cebu City', 'Cebu', 30, 'Partly Cloudy'),
      _createWeather('Manila', 'Metro Manila', 34, 'Sunny'),
      _createWeather('Tagum City', 'Davao del Norte', 29, 'Rainy'),
    ];
  }

  Future<CityWeather> fetchCityDetail(String cityName) async {
    await Future.delayed(Duration(milliseconds: 500 + _random.nextInt(800)));
    if (_random.nextInt(10) == 0)
      throw Exception('Failed to load details for $cityName');
    final cities = {
      'Mati City': ['Davao Oriental', 32, 'Sunny'],
      'Davao City': ['Davao del Sur', 28, 'Cloudy'],
      'Cebu City': ['Cebu', 30, 'Partly Cloudy'],
      'Manila': ['Metro Manila', 34, 'Sunny'],
      'Tagum City': ['Davao del Norte', 29, 'Rainy'],
    };
    final d = cities[cityName] ?? ['Unknown', 27, 'Unknown'];
    return _createWeather(
      cityName,
      d[0] as String,
      d[1] as int,
      d[2] as String,
    );
  }

  CityWeather _createWeather(
    String city,
    String prov,
    int baseTemp,
    String cond,
  ) {
    return CityWeather(
      cityName: city,
      province: prov,
      temperature: baseTemp + _random.nextInt(3) - 1,
      condition: cond,
      humidity: 60 + _random.nextInt(30),
      windSpeed: 5 + _random.nextInt(20).toDouble(),
      forecast: _generateForecast(),
    );
  }

  List<DailyForecast> _generateForecast() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
    final conds = ['Sunny', 'Cloudy', 'Rainy', 'Partly Cloudy'];
    return days
        .map(
          (d) => DailyForecast(
            day: d,
            high: 28 + _random.nextInt(8),
            low: 22 + _random.nextInt(5),
            condition: conds[_random.nextInt(conds.length)],
          ),
        )
        .toList();
  }
}
