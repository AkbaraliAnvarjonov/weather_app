import 'package:flutter/foundation.dart';

@immutable
sealed class Either<L, R> {
  const Either();

  bool get isLeft => this is Left<L, R>;
  bool get isRight => this is Right<L, R>;

  L get left => fold<L>(
        (L value) => value,
        (R right) => throw Exception('Called left on Right'),
      );

  R get right => fold<R>(
        (L left) => throw Exception('Called right on Left'),
        (R value) => value,
      );

  T fold<T>(T Function(L left) fnL, T Function(R right) fnR);

  static Either<L, R> fromRight<L, R>(R value) => Right<L, R>(value);
  static Either<L, R> fromLeft<L, R>(L value) => Left<L, R>(value);
}

final class Left<L, R> extends Either<L, R> {
  const Left(this.value);

  final L value;

  @override
  T fold<T>(T Function(L left) fnL, T Function(R right) fnR) => fnL(value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Left && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

final class Right<L, R> extends Either<L, R> {
  const Right(this.value);

  final R value;

  @override
  T fold<T>(T Function(L left) fnL, T Function(R right) fnR) => fnR(value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Right && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
