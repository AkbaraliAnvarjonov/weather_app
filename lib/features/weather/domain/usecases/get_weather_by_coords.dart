import 'package:equatable/equatable.dart';
import 'package:weather_app/core/either/either.dart';
import 'package:weather_app/core/error/failure.dart';
import 'package:weather_app/core/usecase/usecase.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';

class GetWeatherByCoords extends UseCase<WeatherEntity, CoordsParams> {
  const GetWeatherByCoords(this._repository);

  final WeatherRepository _repository;

  @override
  Future<Either<Failure, WeatherEntity>> call(CoordsParams params) =>
      _repository.getWeatherByCoords(lat: params.lat, lon: params.lon);
}

class CoordsParams extends Equatable {
  const CoordsParams({required this.lat, required this.lon});

  final double lat;
  final double lon;

  @override
  List<Object?> get props => [lat, lon];
}
