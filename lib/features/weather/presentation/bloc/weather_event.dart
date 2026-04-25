part of 'weather_bloc.dart';

sealed class WeatherEvent extends Equatable {
  const WeatherEvent();
}

class WeatherLoadCurrentLocationEvent extends WeatherEvent {
  const WeatherLoadCurrentLocationEvent();

  @override
  List<Object?> get props => [];
}

class WeatherLoadByCoordsEvent extends WeatherEvent {
  const WeatherLoadByCoordsEvent({required this.lat, required this.lon});

  final double lat;
  final double lon;

  @override
  List<Object?> get props => [lat, lon];
}

class WeatherLoadByRegionEvent extends WeatherEvent {
  const WeatherLoadByRegionEvent({required this.region});

  final RegionEntity region;

  @override
  List<Object?> get props => [region];
}

class WeatherRefreshEvent extends WeatherEvent {
  const WeatherRefreshEvent();

  @override
  List<Object?> get props => [];
}
