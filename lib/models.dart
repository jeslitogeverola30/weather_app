class DailyForecast {
  final String day;
  final int high;
  final int low;
  final String condition;
  DailyForecast({
    required this.day,
    required this.high,
    required this.low,
    required this.condition,
  });
}

class CityWeather {
  final String cityName;
  final String province;
  final int temperature;
  final String condition;
  final int humidity;
  final double windSpeed;
  final List<DailyForecast> forecast;
  CityWeather({
    required this.cityName,
    required this.province,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.forecast,
  });
}
