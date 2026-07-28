import 'package:uuid/uuid.dart';

import '../core/result/result.dart';
import '../models/language.dart';
import '../models/translation_entry.dart';
import '../services/ai/pinyin_generator.dart';
import '../services/ai/translator.dart';
import '../services/storage/local_storage_service.dart';

/// Coordinates translation, pinyin generation, and persistence.
abstract interface class TranslationRepository {
  /// Translates text and persists the resulting entry.
  Future<Result<TranslationEntry>> translateText({
    required String text,
    required LanguagePair pair,
  });

  /// Loads recent translation history.
  Future<Result<List<TranslationEntry>>> history();
}

/// Default translation repository.
final class OfflineTranslationRepository implements TranslationRepository {
  /// Creates a repository.
  const OfflineTranslationRepository({
    required Translator translator,
    required PinyinGenerator pinyinGenerator,
    required LocalStorageService storage,
    Uuid uuid = const Uuid(),
  }) : _translator = translator,
       _pinyinGenerator = pinyinGenerator,
       _storage = storage,
       _uuid = uuid;

  final Translator _translator;
  final PinyinGenerator _pinyinGenerator;
  final LocalStorageService _storage;
  final Uuid _uuid;

  @override
  Future<Result<List<TranslationEntry>>> history() => _storage.loadHistory();

  @override
  Future<Result<TranslationEntry>> translateText({
    required String text,
    required LanguagePair pair,
  }) async {
    final translated = await _translator.translate(text: text, pair: pair);
    if (translated is Err<String>) {
      return Result.err(translated.error);
    }
    final translatedText = (translated as Ok<String>).value;
    String? pinyin;
    if (pair.target == AppLanguage.mandarin && translatedText.isNotEmpty) {
      final generated = await _pinyinGenerator.generate(translatedText);
      if (generated is Ok<String>) {
        pinyin = generated.value;
      }
    }
    final entry = TranslationEntry(
      id: _uuid.v7(),
      sourceLanguage: pair.source,
      targetLanguage: pair.target,
      sourceText: text,
      translatedText: translatedText,
      pinyin: pinyin,
      createdAt: DateTime.now(),
    );
    final saved = await _storage.saveTranslation(entry);
    if (saved is Err<void>) {
      return Result.err(saved.error);
    }
    return Result.ok(entry);
  }
}
