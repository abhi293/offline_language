import '../../core/result/app_error.dart';
import '../../core/result/result.dart';
import '../../models/language.dart';
import 'pinyin_generator.dart';
import 'speech_recognizer.dart';
import 'speech_synthesizer.dart';
import 'translator.dart';

/// Sherpa-ONNX integration placeholder behind the speech recognizer contract.
final class SherpaOnnxSpeechRecognizer implements SpeechRecognizer {
  /// Creates a recognizer that can later load a concrete model.
  const SherpaOnnxSpeechRecognizer();

  @override
  Future<Result<String>> recognize({
    required Uri audioUri,
    required AppLanguage language,
  }) async {
    return const Result.err(
      AppError(
        code: AppErrorCode.missingModel,
        message: 'Speech model is not installed yet.',
      ),
    );
  }
}

/// Quantized NLLB integration placeholder behind the translation contract.
final class NllbOfflineTranslator implements Translator {
  /// Creates a translator that can later load a concrete model.
  const NllbOfflineTranslator();

  @override
  Future<Result<String>> translate({
    required String text,
    required LanguagePair pair,
  }) async {
    if (text.trim().isEmpty) {
      return const Result.ok('');
    }
    if (pair.source == pair.target) {
      return Result.ok(text);
    }
    return const Result.err(
      AppError(
        code: AppErrorCode.missingModel,
        message: 'Translation model is not installed yet.',
      ),
    );
  }
}

/// Piper integration placeholder behind the speech synthesis contract.
final class PiperSpeechSynthesizer implements SpeechSynthesizer {
  /// Creates a synthesizer that can later load a concrete voice.
  const PiperSpeechSynthesizer();

  @override
  Future<Result<Uri>> synthesize({
    required String text,
    required AppLanguage language,
    required double speed,
    String? voiceName,
  }) async {
    return const Result.err(
      AppError(
        code: AppErrorCode.missingModel,
        message: 'Voice model is not installed yet.',
      ),
    );
  }
}

/// Lightweight local pinyin generator placeholder.
final class RuleBasedPinyinGenerator implements PinyinGenerator {
  /// Creates a pinyin generator.
  const RuleBasedPinyinGenerator();

  @override
  Future<Result<String>> generate(String hanzi) async {
    if (hanzi.trim().isEmpty) {
      return const Result.ok('');
    }
    return const Result.ok('pinyin will appear after model integration');
  }
}
