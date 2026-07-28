import 'language.dart';

/// Persisted translation item for history, favorites, and pinned phrases.
final class TranslationEntry {
  /// Creates a translation entry.
  const TranslationEntry({
    required this.id,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.sourceText,
    required this.translatedText,
    required this.createdAt,
    this.pinyin,
    this.isFavorite = false,
    this.isPinned = false,
  });

  /// Unique local identifier.
  final String id;

  /// Source language.
  final AppLanguage sourceLanguage;

  /// Target language.
  final AppLanguage targetLanguage;

  /// Recognized or typed source text.
  final String sourceText;

  /// Translated target text.
  final String translatedText;

  /// Pinyin for Chinese text when available.
  final String? pinyin;

  /// Whether the entry is favorited.
  final bool isFavorite;

  /// Whether the entry is pinned.
  final bool isPinned;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Returns a modified copy.
  TranslationEntry copyWith({bool? isFavorite, bool? isPinned}) {
    return TranslationEntry(
      id: id,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
      sourceText: sourceText,
      translatedText: translatedText,
      createdAt: createdAt,
      pinyin: pinyin,
      isFavorite: isFavorite ?? this.isFavorite,
      isPinned: isPinned ?? this.isPinned,
    );
  }

  /// Serializes for Hive map storage.
  Map<String, Object?> toMap() => {
    'id': id,
    'sourceLanguage': sourceLanguage.code,
    'targetLanguage': targetLanguage.code,
    'sourceText': sourceText,
    'translatedText': translatedText,
    'pinyin': pinyin,
    'isFavorite': isFavorite,
    'isPinned': isPinned,
    'createdAt': createdAt.toIso8601String(),
  };

  /// Deserializes from Hive map storage.
  static TranslationEntry fromMap(Map<dynamic, dynamic> map) {
    AppLanguage parseLanguage(Object? value) => AppLanguage.values.firstWhere(
      (language) => language.code == value,
      orElse: () => AppLanguage.english,
    );

    return TranslationEntry(
      id: map['id'] as String,
      sourceLanguage: parseLanguage(map['sourceLanguage']),
      targetLanguage: parseLanguage(map['targetLanguage']),
      sourceText: map['sourceText'] as String,
      translatedText: map['translatedText'] as String,
      pinyin: map['pinyin'] as String?,
      isFavorite: map['isFavorite'] as bool? ?? false,
      isPinned: map['isPinned'] as bool? ?? false,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
