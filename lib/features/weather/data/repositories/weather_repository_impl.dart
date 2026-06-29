import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_data_source.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl(this._remoteDataSource);

  final WeatherRemoteDataSource _remoteDataSource;

  @override
  Future<Weather> getWeatherByCity(String cityName) async {
    final city = await _remoteDataSource.searchCity(cityName);
    return _remoteDataSource.getWeather(city: city);
  }
}
