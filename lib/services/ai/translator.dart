import '../../core/result/result.dart';
import '../../models/language.dart';

/// Translates text between installed offline language models.
abstract interface class Translator {
  /// Translates text for the requested language pair.
  Future<Result<String>> translate({
    required String text,
    required LanguagePair pair,
  });
}
