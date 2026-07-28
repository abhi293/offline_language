import 'package:hive_flutter/hive_flutter.dart';

import '../../core/result/app_error.dart';
import '../../core/result/result.dart';
import '../../models/app_settings.dart';
import '../../models/translation_entry.dart';
import 'local_storage_service.dart';

/// Hive-backed local storage using primitive maps to avoid generated adapters.
final class HiveLocalStorageService implements LocalStorageService {
  static const _historyBoxName = 'translation_history';
  static const _settingsBoxName = 'settings';
  static const _settingsKey = 'app_settings';

  Box<dynamic>? _historyBox;
  Box<dynamic>? _settingsBox;

  @override
  Future<Result<void>> initialize() async {
    try {
      await Hive.initFlutter();
      _historyBox = await Hive.openBox<dynamic>(_historyBoxName);
      _settingsBox = await Hive.openBox<dynamic>(_settingsBoxName);
      return const Result.ok(null);
    } catch (error) {
      return Result.err(
        AppError(
          code: AppErrorCode.storageUnavailable,
          message: 'Local storage could not be opened.',
          details: error,
        ),
      );
    }
  }

  @override
  Future<Result<List<TranslationEntry>>> loadHistory() async {
    final box = _historyBox;
    if (box == null) {
      return const Result.err(
        AppError(
          code: AppErrorCode.storageUnavailable,
          message: 'History storage is not initialized.',
        ),
      );
    }
    final entries =
        box.values
            .whereType<Map<dynamic, dynamic>>()
            .map(TranslationEntry.fromMap)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Result.ok(entries);
  }

  @override
  Future<Result<void>> saveSettings(AppSettings settings) async {
    final box = _settingsBox;
    if (box == null) {
      return const Result.err(
        AppError(
          code: AppErrorCode.storageUnavailable,
          message: 'Settings storage is not initialized.',
        ),
      );
    }
    await box.put(_settingsKey, settings.toMap());
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> saveTranslation(TranslationEntry entry) async {
    final box = _historyBox;
    if (box == null) {
      return const Result.err(
        AppError(
          code: AppErrorCode.storageUnavailable,
          message: 'History storage is not initialized.',
        ),
      );
    }
    await box.put(entry.id, entry.toMap());
    return const Result.ok(null);
  }

  @override
  Future<Result<AppSettings>> loadSettings() async {
    final box = _settingsBox;
    if (box == null) {
      return const Result.err(
        AppError(
          code: AppErrorCode.storageUnavailable,
          message: 'Settings storage is not initialized.',
        ),
      );
    }
    final raw = box.get(_settingsKey);
    return Result.ok(
      AppSettings.fromMap(raw is Map<dynamic, dynamic> ? raw : null),
    );
  }
}
