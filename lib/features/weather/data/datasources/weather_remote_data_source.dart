import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/app_exception.dart';
import '../models/city_model.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<CityModel> searchCity(String cityName);
  Future<WeatherModel> getWeather({required CityModel city});
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  WeatherRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<CityModel> searchCity(String cityName) async {
    try {
      final Response<dynamic> response = await _dio.get(
        '${AppConstants.geocodingBaseUrl}/search',
        queryParameters: <String, dynamic>{
          'name': cityName,
          'count': 1,
          'language': 'en',
          'format': 'json',
        },
      );

      final Map<String, dynamic> data = Map<String, dynamic>.from(
        response.data as Map,
      );

      final List<dynamic>? results = data['results'] as List<dynamic>?;

      if (results == null || results.isEmpty) {
        throw AppException('No city found for "$cityName".');
      }

      return CityModel.fromJson(Map<String, dynamic>.from(results.first as Map));
    } on DioException catch (error) {
      throw AppException(error.message ?? 'Failed to search city.');
    } catch (error) {
      if (error is AppException) rethrow;
      throw AppException('Unexpected error while searching city.');
    }
  }

  @override
  Future<WeatherModel> getWeather({required CityModel city}) async {
    try {
      final Response<dynamic> response = await _dio.get(
        '${AppConstants.weatherBaseUrl}/forecast',
        queryParameters: <String, dynamic>{
          'latitude': city.latitude,
          'longitude': city.longitude,
          'current_weather': true,
          'daily': 'weathercode,temperature_2m_max,temperature_2m_min',
          'forecast_days': 5,
          'timezone': 'auto',
        },
      );

      final Map<String, dynamic> data = Map<String, dynamic>.from(
        response.data as Map,
      );

      return WeatherModel.fromJson(
        json: data,
        cityName: city.name,
        country: city.country,
        latitude: city.latitude,
        longitude: city.longitude,
      );
    } on DioException catch (error) {
      throw AppException(error.message ?? 'Failed to fetch weather.');
    } catch (error) {
      if (error is AppException) rethrow;
      throw AppException('Unexpected error while fetching weather.');
    }
  }
}
