import 'package:flutter/material.dart';
import '../models.dart';
import '../services.dart';
import '../utils.dart';

class CityDetailScreen extends StatefulWidget {
  final String cityName;
  final WeatherService weatherService;
  CityDetailScreen({required this.cityName, required this.weatherService});
  @override
  State<CityDetailScreen> createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  late Future<CityWeather> _detailFuture;
  @override
  void initState() {
    super.initState();
    _detailFuture = widget.weatherService.fetchCityDetail(widget.cityName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.cityName)),
      body: FutureBuilder<CityWeather>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.teal.withOpacity(0.1),
                    ),
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.teal.shade700,
                      ),
                      strokeWidth: 3,
                    ),
                  ),
                ],
              ),
            );
          if (snapshot.hasError)
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.redAccent.withOpacity(0.1),
                    ),
                    child: Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.redAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Failed to load details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      '${snapshot.error}',
                      style: TextStyle(color: Colors.grey[600]),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 28),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade700,
                      padding: EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: Icon(Icons.refresh),
                    label: Text('Retry'),
                    onPressed: () {
                      setState(() {
                        _detailFuture = widget.weatherService.fetchCityDetail(
                          widget.cityName,
                        );
                      });
                    },
                  ),
                ],
              ),
            );
          return _buildDetailView(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildDetailView(CityWeather w) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: getWeatherColor(w.condition).withOpacity(0.2),
                    ),
                    child: Icon(
                      getWeatherIcon(w.condition),
                      size: 56,
                      color: getWeatherColor(w.condition),
                    ),
                  ),
                  SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${w.temperature}°C',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      Text(
                        w.condition,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        w.province,
                        style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              _buildStatCard(
                'Humidity',
                '${w.humidity}%',
                Icons.water_drop,
                Colors.cyan,
              ),
              SizedBox(width: 12),
              _buildStatCard(
                'Wind',
                '${w.windSpeed.toStringAsFixed(0)} km/h',
                Icons.air,
                Colors.orange,
              ),
            ],
          ),
          SizedBox(height: 28),
          Text(
            '5-Day Forecast',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 12),
          ...w.forecast.map(
            (day) => Card(
              child: ListTile(
                leading: Icon(
                  getWeatherIcon(day.condition),
                  color: getWeatherColor(day.condition),
                  size: 28,
                ),
                title: Text(
                  day.day,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                subtitle: Text(
                  day.condition,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                trailing: Text(
                  '${day.high}° / ${day.low}°',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              Icon(icon, color: color, size: 32),
              SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
