import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.description,
    required super.humidity,
    required super.windSpeed,
    required super.iconCode,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List<dynamic>).first as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;

    return WeatherModel(
      cityName: json['name'] as String? ?? '',
      temperature: (main['temp'] as num).toDouble(),
      description: weather['description'] as String? ?? '',
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: (wind['speed'] as num).toDouble(),
      iconCode: weather['icon'] as String? ?? '01d',
      feelsLike: (main['feels_like'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': cityName,
        'main': {
          'temp': temperature,
          'humidity': humidity,
          'feels_like': feelsLike,
          'temp_min': tempMin,
          'temp_max': tempMax,
        },
        'weather': [
          {'description': description, 'icon': iconCode}
        ],
        'wind': {'speed': windSpeed},
      };
}
