import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  const WeatherEntity({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.iconCode,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
  });

  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;
  final String iconCode;
  final double feelsLike;
  final double tempMin;
  final double tempMax;

  @override
  List<Object?> get props => [
        cityName,
        temperature,
        description,
        humidity,
        windSpeed,
        iconCode,
        feelsLike,
        tempMin,
        tempMax,
      ];
}
