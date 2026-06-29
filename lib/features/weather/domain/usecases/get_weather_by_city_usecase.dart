import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetWeatherByCityUseCase {
  const GetWeatherByCityUseCase(this._repository);

  final WeatherRepository _repository;

  Future<Weather> call(String cityName) {
    return _repository.getWeatherByCity(cityName);
  }
}
