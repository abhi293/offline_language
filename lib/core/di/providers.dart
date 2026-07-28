import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../repositories/model_repository.dart';
import '../../repositories/translation_repository.dart';
import '../../services/ai/offline_ai_services.dart';
import '../../services/ai/pinyin_generator.dart';
import '../../services/ai/speech_recognizer.dart';
import '../../services/ai/speech_synthesizer.dart';
import '../../services/ai/translator.dart';
import '../../services/audio/audio_recorder_service.dart';
import '../../services/audio/record_audio_recorder_service.dart';
import '../../services/storage/hive_local_storage_service.dart';
import '../../services/storage/local_storage_service.dart';
import '../logging/app_logger.dart';

/// Application logger provider.
final appLoggerProvider = Provider<AppLogger>(
  (ref) => ConsoleAppLogger(enabled: kDebugMode),
);

/// Local storage provider.
final localStorageServiceProvider = Provider<LocalStorageService>(
  (ref) => HiveLocalStorageService(),
);

/// Speech recognition provider.
final speechRecognizerProvider = Provider<SpeechRecognizer>(
  (ref) => const SherpaOnnxSpeechRecognizer(),
);

/// Translator provider.
final translatorProvider = Provider<Translator>(
  (ref) => const NllbOfflineTranslator(),
);

/// Speech synthesis provider.
final speechSynthesizerProvider = Provider<SpeechSynthesizer>(
  (ref) => const PiperSpeechSynthesizer(),
);

/// Pinyin generation provider.
final pinyinGeneratorProvider = Provider<PinyinGenerator>(
  (ref) => const RuleBasedPinyinGenerator(),
);

/// Audio recorder provider.
final audioRecorderServiceProvider = Provider<AudioRecorderService>(
  (ref) => RecordAudioRecorderService(),
);

/// Translation repository provider.
final translationRepositoryProvider = Provider<TranslationRepository>(
  (ref) => OfflineTranslationRepository(
    translator: ref.watch(translatorProvider),
    pinyinGenerator: ref.watch(pinyinGeneratorProvider),
    storage: ref.watch(localStorageServiceProvider),
  ),
);

/// Model repository provider.
final modelRepositoryProvider = Provider<ModelRepository>(
  (ref) => const StaticModelRepository(),
);
