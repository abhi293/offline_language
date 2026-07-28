import '../../core/result/result.dart';

/// Abstracts microphone capture from the presentation layer.
abstract interface class AudioRecorderService {
  /// Requests microphone readiness.
  Future<Result<void>> ensurePermission();

  /// Starts recording and returns the planned output URI.
  Future<Result<Uri>> start();

  /// Stops recording and returns the captured audio URI.
  Future<Result<Uri>> stop();
}
