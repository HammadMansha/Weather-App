import '../../domain/entities/daily_forecast.dart';

class DailyForecastModel extends DailyForecast {
  const DailyForecastModel({
    required super.date,
    required super.minTemperature,
    required super.maxTemperature,
    required super.weatherCode,
  });
}
