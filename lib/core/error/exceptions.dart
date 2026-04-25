class ServerException implements Exception {
  const ServerException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;
}

class NoInternetException implements Exception {
  const NoInternetException();
}

class LocationException implements Exception {
  const LocationException({this.message = 'Unable to get location'});

  final String message;
}

class CacheException implements Exception {
  const CacheException({required this.message});

  final String message;

  @override
  String toString() => message;
}
