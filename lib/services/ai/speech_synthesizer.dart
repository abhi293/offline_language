import '../../core/result/result.dart';
import '../../models/language.dart';

/// Converts text into local synthesized speech.
abstract interface class SpeechSynthesizer {
  /// Synthesizes speech and returns a local audio URI.
  Future<Result<Uri>> synthesize({
    required String text,
    required AppLanguage language,
    required double speed,
    String? voiceName,
  });
}
