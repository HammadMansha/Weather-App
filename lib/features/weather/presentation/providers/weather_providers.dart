import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/dio_provider.dart';
import '../../data/datasources/weather_remote_data_source.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../../domain/usecases/get_weather_by_city_usecase.dart';

final weatherRemoteDataSourceProvider = Provider<WeatherRemoteDataSource>((ref) {
  return WeatherRemoteDataSourceImpl(ref.read(dioProvider));
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(ref.read(weatherRemoteDataSourceProvider));
});

final getWeatherByCityUseCaseProvider = Provider<GetWeatherByCityUseCase>((ref) {
  return GetWeatherByCityUseCase(ref.read(weatherRepositoryProvider));
});

final selectedCityProvider = StateProvider<String>((ref) {
  return AppConstants.defaultCity;
});

final weatherProvider = FutureProvider<Weather>((ref) async {
  final String city = ref.watch(selectedCityProvider);
  final GetWeatherByCityUseCase useCase = ref.read(
    getWeatherByCityUseCaseProvider,
  );
  return useCase(city);
});
