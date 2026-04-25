import 'package:weather_app/core/either/either.dart';
import 'package:weather_app/core/error/failure.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

import '../../../../core/error/exceptions.dart';
import '../../data/datasources/weather_remote_datasource.dart';

part '../../data/repository/weather_repository_impl.dart';

abstract class WeatherRepository {
  const WeatherRepository();

  Future<Either<Failure, WeatherEntity>> getWeatherByCoords({
    required double lat,
    required double lon,
  });

  Future<Either<Failure, WeatherEntity>> getWeatherByCity({
    required String city,
  });
}
