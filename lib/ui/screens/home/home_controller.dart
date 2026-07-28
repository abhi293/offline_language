import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/result/result.dart';
import '../../../models/language.dart';

/// Home screen state.
final class HomeState {
  /// Creates state.
  const HomeState({
    this.pair = const LanguagePair(
      source: AppLanguage.english,
      target: AppLanguage.mandarin,
    ),
    this.sourceText = '',
    this.translatedText = '',
    this.pinyin,
    this.errorMessage,
    this.isBusy = false,
    this.isRecording = false,
  });

  /// Active language pair.
  final LanguagePair pair;

  /// Source text.
  final String sourceText;

  /// Translated text.
  final String translatedText;

  /// Pinyin text.
  final String? pinyin;

  /// Recoverable error message.
  final String? errorMessage;

  /// Whether work is active.
  final bool isBusy;

  /// Whether recording is active.
  final bool isRecording;

  /// Returns a modified copy.
  HomeState copyWith({
    LanguagePair? pair,
    String? sourceText,
    String? translatedText,
    String? pinyin,
    String? errorMessage,
    bool? isBusy,
    bool? isRecording,
    bool clearError = false,
  }) {
    return HomeState(
      pair: pair ?? this.pair,
      sourceText: sourceText ?? this.sourceText,
      translatedText: translatedText ?? this.translatedText,
      pinyin: pinyin ?? this.pinyin,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      isBusy: isBusy ?? this.isBusy,
      isRecording: isRecording ?? this.isRecording,
    );
  }
}

/// Home controller provider.
final homeControllerProvider = NotifierProvider<HomeController, HomeState>(
  HomeController.new,
);

/// Coordinates home screen actions.
final class HomeController extends Notifier<HomeState> {
  @override
  HomeState build() => const HomeState();

  /// Sets source text.
  void setSourceText(String text) {
    state = state.copyWith(sourceText: text, clearError: true);
  }

  /// Sets the source language.
  void setSourceLanguage(AppLanguage language) {
    state = state.copyWith(
      pair: LanguagePair(source: language, target: state.pair.target),
      clearError: true,
    );
  }

  /// Sets the target language.
  void setTargetLanguage(AppLanguage language) {
    state = state.copyWith(
      pair: LanguagePair(source: state.pair.source, target: language),
      clearError: true,
    );
  }

  /// Swaps source and target languages.
  void swapLanguages() {
    state = state.copyWith(pair: state.pair.swapped(), clearError: true);
  }

  /// Toggles the microphone recording state.
  Future<void> toggleRecording() async {
    final recorder = ref.read(audioRecorderServiceProvider);
    if (state.isRecording) {
      final stopped = await recorder.stop();
      state = switch (stopped) {
        Ok<Uri>() => state.copyWith(isRecording: false, clearError: true),
        Err<Uri>() => state.copyWith(
          isRecording: false,
          errorMessage: stopped.error.message,
        ),
      };
      return;
    }
    final started = await recorder.start();
    state = switch (started) {
      Ok<Uri>() => state.copyWith(isRecording: true, clearError: true),
      Err<Uri>() => state.copyWith(errorMessage: started.error.message),
    };
  }

  /// Translates typed text.
  Future<void> translate() async {
    if (state.sourceText.trim().isEmpty) {
      return;
    }
    state = state.copyWith(isBusy: true, clearError: true);
    final repository = ref.read(translationRepositoryProvider);
    final result = await repository.translateText(
      text: state.sourceText,
      pair: state.pair,
    );
    state = switch (result) {
      Ok(value: final entry) => state.copyWith(
        translatedText: entry.translatedText,
        pinyin: entry.pinyin,
        isBusy: false,
        clearError: true,
      ),
      Err(error: final error) => state.copyWith(
        isBusy: false,
        errorMessage: error.message,
      ),
    };
  }
}
