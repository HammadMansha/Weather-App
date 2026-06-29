import 'daily_forecast.dart';

class Weather {
  const Weather({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.time,
    required this.latitude,
    required this.longitude,
    required this.forecast,
  });

  final String cityName;
  final String country;
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final DateTime time;
  final double latitude;
  final double longitude;
  final List<DailyForecast> forecast;

  String get locationLabel => '$cityName, $country';
}
