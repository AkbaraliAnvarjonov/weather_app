import 'package:weather_app/core/either/either.dart';
import 'package:weather_app/core/error/failure.dart';

abstract class UseCase<Type, Params> {
  const UseCase();

  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {}
