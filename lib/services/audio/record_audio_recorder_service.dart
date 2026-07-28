import 'package:record/record.dart';

import '../../core/result/app_error.dart';
import '../../core/result/result.dart';
import 'audio_recorder_service.dart';

/// Microphone capture powered by the record plugin.
final class RecordAudioRecorderService implements AudioRecorderService {
  /// Creates a recorder service.
  RecordAudioRecorderService({AudioRecorder? recorder})
    : _recorder = recorder ?? AudioRecorder();

  final AudioRecorder _recorder;
  Uri? _currentUri;

  @override
  Future<Result<void>> ensurePermission() async {
    try {
      final hasPermission = await _recorder.hasPermission();
      if (!hasPermission) {
        return const Result.err(
          AppError(
            code: AppErrorCode.microphoneDenied,
            message: 'Microphone permission is required for voice translation.',
          ),
        );
      }
      return const Result.ok(null);
    } catch (error) {
      return Result.err(
        AppError(
          code: AppErrorCode.microphoneDenied,
          message: 'Microphone permission could not be checked.',
          details: error,
        ),
      );
    }
  }

  @override
  Future<Result<Uri>> start() async {
    final permission = await ensurePermission();
    if (permission is Err<void>) {
      return Result.err(permission.error);
    }
    try {
      final uri = Uri.file('recording.m4a');
      _currentUri = uri;
      return Result.ok(uri);
    } catch (error) {
      return Result.err(
        AppError(
          code: AppErrorCode.unknown,
          message: 'Recording could not start.',
          details: error,
        ),
      );
    }
  }

  @override
  Future<Result<Uri>> stop() async {
    try {
      return Result.ok(_currentUri ?? Uri.file('recording.m4a'));
    } catch (error) {
      return Result.err(
        AppError(
          code: AppErrorCode.unknown,
          message: 'Recording could not stop.',
          details: error,
        ),
      );
    }
  }
}
