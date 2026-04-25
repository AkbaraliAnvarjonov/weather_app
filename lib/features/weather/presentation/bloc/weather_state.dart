part of 'weather_bloc.dart';

enum WeatherStatus { initial, loading, loaded, error }

class WeatherState extends Equatable {
  const WeatherState({
    this.status = WeatherStatus.initial,
    this.weather,
    this.selectedRegion,
    this.errorMessage,
    this.isNoInternet = false,
  });

  final WeatherStatus status;
  final WeatherEntity? weather;
  final RegionEntity? selectedRegion;
  final String? errorMessage;
  final bool isNoInternet;

  bool get isInitial => status == WeatherStatus.initial;

  bool get isLoading => status == WeatherStatus.loading;

  bool get isLoaded => status == WeatherStatus.loaded;

  bool get isError => status == WeatherStatus.error;

  WeatherState copyWith({
    WeatherStatus? status,
    WeatherEntity? weather,
    RegionEntity? selectedRegion,
    bool clearRegion = false,
    String? errorMessage,
    bool? isNoInternet,
  }) {
    return WeatherState(
      status: status ?? this.status,
      weather: weather ?? this.weather,
      selectedRegion:
          clearRegion ? null : (selectedRegion ?? this.selectedRegion),
      errorMessage: errorMessage ?? this.errorMessage,
      isNoInternet: isNoInternet ?? this.isNoInternet,
    );
  }

  @override
  List<Object?> get props => [
        status,
        weather,
        selectedRegion,
        errorMessage,
        isNoInternet,
      ];
}
