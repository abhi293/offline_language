import '../../core/result/result.dart';
import '../../models/language.dart';

/// Converts local audio into text without network access.
abstract interface class SpeechRecognizer {
  /// Recognizes speech from an audio file path.
  Future<Result<String>> recognize({
    required Uri audioUri,
    required AppLanguage language,
  });
}
