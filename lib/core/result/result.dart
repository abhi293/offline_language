import 'app_error.dart';

/// A typed success-or-failure value used across services and repositories.
sealed class Result<T> {
  const Result();

  /// Creates a successful result.
  const factory Result.ok(T value) = Ok<T>;

  /// Creates a failed result.
  const factory Result.err(AppError error) = Err<T>;

  /// Returns true when this value contains data.
  bool get isOk => this is Ok<T>;

  /// Maps successful values while preserving errors.
  Result<R> map<R>(R Function(T value) mapper) {
    final current = this;
    return switch (current) {
      Ok<T>() => Result.ok(mapper(current.value)),
      Err<T>() => Result.err(current.error),
    };
  }
}

/// Successful result value.
final class Ok<T> extends Result<T> {
  /// Creates a successful result.
  const Ok(this.value);

  /// Wrapped value.
  final T value;
}

/// Failed result value.
final class Err<T> extends Result<T> {
  /// Creates a failed result.
  const Err(this.error);

  /// Wrapped error.
  final AppError error;
}
