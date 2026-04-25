part of '../../domain/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl(this._remoteDataSource);

  final WeatherRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, WeatherEntity>> getWeatherByCoords({
    required double lat,
    required double lon,
  }) async {
    try {
      final result = await _remoteDataSource.getWeatherByCoords(
        lat: lat,
        lon: lon,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NoInternetException {
      return const Left(NoInternetFailure());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WeatherEntity>> getWeatherByCity({
    required String city,
  }) async {
    try {
      final result = await _remoteDataSource.getWeatherByCity(city: city);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NoInternetException {
      return const Left(NoInternetFailure());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
