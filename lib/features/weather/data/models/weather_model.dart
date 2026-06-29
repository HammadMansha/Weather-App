import '../../domain/entities/weather.dart';
import 'daily_forecast_model.dart';

class WeatherModel extends Weather {
  const WeatherModel({
    required super.cityName,
    required super.country,
    required super.temperature,
    required super.windSpeed,
    required super.weatherCode,
    required super.time,
    required super.latitude,
    required super.longitude,
    required super.forecast,
  });

  factory WeatherModel.fromJson({
    required Map<String, dynamic> json,
    required String cityName,
    required String country,
    required double latitude,
    required double longitude,
  }) {
    final Map<String, dynamic> current =
        Map<String, dynamic>.from(json['current_weather'] as Map);
    final Map<String, dynamic> daily =
        Map<String, dynamic>.from(json['daily'] as Map);

    final List<dynamic> dates = daily['time'] as List<dynamic>;
    final List<dynamic> maxTemps = daily['temperature_2m_max'] as List<dynamic>;
    final List<dynamic> minTemps = daily['temperature_2m_min'] as List<dynamic>;
    final List<dynamic> codes = daily['weathercode'] as List<dynamic>;

    final List<DailyForecastModel> forecast = <DailyForecastModel>[];

    for (int index = 0; index < dates.length && index < 5; index++) {
      forecast.add(
        DailyForecastModel(
          date: DateTime.parse(dates[index] as String),
          minTemperature: (minTemps[index] as num).toDouble(),
          maxTemperature: (maxTemps[index] as num).toDouble(),
          weatherCode: codes[index] as int,
        ),
      );
    }

    return WeatherModel(
      cityName: cityName,
      country: country,
      temperature: (current['temperature'] as num).toDouble(),
      windSpeed: (current['windspeed'] as num).toDouble(),
      weatherCode: current['weathercode'] as int,
      time: DateTime.parse(current['time'] as String),
      latitude: latitude,
      longitude: longitude,
      forecast: forecast,
    );
  }
}
