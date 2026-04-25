import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/core/utils/constants.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_coords.dart';
import 'package:weather_app/features/weather/presentation/bloc/weather_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  // Dio
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: kWeatherApiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    return dio;
  });

  // DataSources
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(sl<Dio>()),
  );

  // Repository
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(sl<WeatherRemoteDataSource>()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetWeatherByCoords(sl<WeatherRepository>()));
  sl.registerLazySingleton(() => GetWeatherByCity(sl<WeatherRepository>()));

  // BLoC
  sl.registerFactory(
    () => WeatherBloc(
      getWeatherByCoords: sl<GetWeatherByCoords>(),
      getWeatherByCity: sl<GetWeatherByCity>(),
    ),
  );
}
