import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/core/error/failure.dart';
import 'package:weather_app/core/utils/constants.dart';
import 'package:weather_app/features/weather/domain/entities/region_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_coords.dart';

part 'weather_event.dart';

part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({
    required this.getWeatherByCoords,
    required this.getWeatherByCity,
  }) : super(const WeatherState()) {
    on<WeatherLoadCurrentLocationEvent>(_onLoadCurrentLocation);
    on<WeatherLoadByCoordsEvent>(_onLoadByCoords);
    on<WeatherLoadByRegionEvent>(_onLoadByRegion);
    on<WeatherRefreshEvent>(_onRefresh);
  }

  final GetWeatherByCoords getWeatherByCoords;
  final GetWeatherByCity getWeatherByCity;

  Future<void> _onLoadCurrentLocation(
    WeatherLoadCurrentLocationEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(status: WeatherStatus.loading, clearRegion: true));

    try {
      final position = await _determinePosition();

      final result = await getWeatherByCoords(
        CoordsParams(lat: position.latitude, lon: position.longitude),
      );

      result.fold(
        (Failure failure) => emit(
          state.copyWith(
            status: WeatherStatus.error,
            errorMessage: failure.message,
            isNoInternet: failure is NoInternetFailure,
          ),
        ),
        (WeatherEntity weather) => emit(
          state.copyWith(
            status: WeatherStatus.loaded,
            weather: weather,
            clearRegion: true,
          ),
        ),
      );
    } catch (e) {
      log('Location error: $e');
      // Fallback to Tashkent if location fails
      await _loadDefaultCity(emit);
    }
  }

  Future<void> _onLoadByCoords(
    WeatherLoadByCoordsEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(status: WeatherStatus.loading));

    final result = await getWeatherByCoords(
      CoordsParams(lat: event.lat, lon: event.lon),
    );

    result.fold(
      (Failure failure) => emit(
        state.copyWith(
          status: WeatherStatus.error,
          errorMessage: failure.message,
          isNoInternet: failure is NoInternetFailure,
        ),
      ),
      (WeatherEntity weather) => emit(
        state.copyWith(
          status: WeatherStatus.loaded,
          weather: weather,
        ),
      ),
    );
  }

  Future<void> _onLoadByRegion(
    WeatherLoadByRegionEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(
      status: WeatherStatus.loading,
      selectedRegion: event.region,
    ));

    final result = await getWeatherByCoords(
      CoordsParams(lat: event.region.lat, lon: event.region.lon),
    );

    result.fold(
      (Failure failure) => emit(
        state.copyWith(
          status: WeatherStatus.error,
          errorMessage: failure.message,
          isNoInternet: failure is NoInternetFailure,
        ),
      ),
      (WeatherEntity weather) => emit(
        state.copyWith(
          status: WeatherStatus.loaded,
          weather: weather,
          selectedRegion: event.region,
        ),
      ),
    );
  }

  Future<void> _onRefresh(
    WeatherRefreshEvent event,
    Emitter<WeatherState> emit,
  ) async {
    if (state.selectedRegion != null) {
      add(WeatherLoadByRegionEvent(region: state.selectedRegion!));
    } else {
      add(const WeatherLoadCurrentLocationEvent());
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low,
      timeLimit: Duration(seconds: 10),
    );
  }

  Future<void> _loadDefaultCity(Emitter<WeatherState> emit) async {
    final result = await getWeatherByCity(
      const CityParams(city: kDefaultCity),
    );

    result.fold(
      (Failure failure) => emit(
        state.copyWith(
          status: WeatherStatus.error,
          errorMessage: failure.message,
          isNoInternet: failure is NoInternetFailure,
        ),
      ),
      (WeatherEntity weather) => emit(
        state.copyWith(
          status: WeatherStatus.loaded,
          weather: weather,
          clearRegion: true,
        ),
      ),
    );
  }
}
