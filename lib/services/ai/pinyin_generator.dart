import '../../core/result/result.dart';

/// Generates pinyin for Mandarin text.
abstract interface class PinyinGenerator {
  /// Generates pinyin syllables for Chinese text.
  Future<Result<String>> generate(String hanzi);
}
