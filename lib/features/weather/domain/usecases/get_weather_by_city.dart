import 'package:equatable/equatable.dart';
import 'package:weather_app/core/either/either.dart';
import 'package:weather_app/core/error/failure.dart';
import 'package:weather_app/core/usecase/usecase.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';

class GetWeatherByCity extends UseCase<WeatherEntity, CityParams> {
  const GetWeatherByCity(this._repository);

  final WeatherRepository _repository;

  @override
  Future<Either<Failure, WeatherEntity>> call(CityParams params) =>
      _repository.getWeatherByCity(city: params.city);
}

class CityParams extends Equatable {
  const CityParams({required this.city});

  final String city;

  @override
  List<Object?> get props => [city];
}
