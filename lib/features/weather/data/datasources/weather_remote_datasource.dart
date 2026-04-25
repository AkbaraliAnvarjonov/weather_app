import 'package:dio/dio.dart';
import 'package:weather_app/core/error/exceptions.dart';
import 'package:weather_app/core/utils/constants.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getWeatherByCoords({
    required double lat,
    required double lon,
  });

  Future<WeatherModel> getWeatherByCity({required String city});
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  const WeatherRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<WeatherModel> getWeatherByCoords({
    required double lat,
    required double lon,
  }) async {
    try {
      final response = await _dio.get(
        '$kWeatherApiBaseUrl/weather',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': kWeatherApiKey,
          'units': 'metric',
          'lang': 'uz',
        },
      );
      return WeatherModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(
        message: _handleDioError(e),
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<WeatherModel> getWeatherByCity({required String city}) async {
    try {
      final response = await _dio.get(
        '$kWeatherApiBaseUrl/weather',
        queryParameters: {
          'q': city,
          'appid': kWeatherApiKey,
          'units': 'metric',
          'lang': 'uz',
        },
      );
      return WeatherModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(
        message: _handleDioError(e),
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Connection timeout. Please check your internet.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return e.response?.data?['message']?.toString() ??
            'Something went wrong. Please try again.';
    }
  }
}
