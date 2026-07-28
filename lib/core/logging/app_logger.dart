/// Supported structured log levels.
enum LogLevel { debug, info, warning, error }

/// Minimal structured logger that can be swapped for a richer sink later.
abstract interface class AppLogger {
  /// Writes a structured log event.
  void log(
    LogLevel level,
    String message, {
    Map<String, Object?> context = const {},
    Object? error,
    StackTrace? stackTrace,
  });
}

/// Console logger intended for local development.
final class ConsoleAppLogger implements AppLogger {
  /// Creates a console logger.
  const ConsoleAppLogger({required this.enabled});

  /// Whether logs should be emitted.
  final bool enabled;

  @override
  void log(
    LogLevel level,
    String message, {
    Map<String, Object?> context = const {},
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!enabled) {
      return;
    }
    // ignore: avoid_print
    print({
      'level': level.name,
      'message': message,
      if (context.isNotEmpty) 'context': context,
      if (error != null) 'error': error.toString(),
    });
  }
}
