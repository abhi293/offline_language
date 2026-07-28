import '../../core/result/result.dart';
import '../../models/app_settings.dart';
import '../../models/translation_entry.dart';

/// Local persistence boundary for app data.
abstract interface class LocalStorageService {
  /// Initializes local persistence.
  Future<Result<void>> initialize();

  /// Saves a translation entry.
  Future<Result<void>> saveTranslation(TranslationEntry entry);

  /// Loads translation history.
  Future<Result<List<TranslationEntry>>> loadHistory();

  /// Saves settings.
  Future<Result<void>> saveSettings(AppSettings settings);

  /// Loads settings.
  Future<Result<AppSettings>> loadSettings();
}
