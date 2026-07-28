# Offline Translator

A production-shaped Flutter architecture for a fully offline English and
Mandarin voice translator.

## Current Milestone

This milestone builds the app architecture and UI skeleton:

- Clean Architecture folders for presentation, business logic, data, AI
  inference, and platform boundaries.
- Riverpod dependency injection.
- GoRouter navigation.
- Hive-backed local storage abstraction for history, favorites, pinned phrases,
  recent phrases, and settings.
- Swappable interfaces for speech recognition, translation, speech synthesis,
  and pinyin generation.
- Material 3 screens for splash, home, conversation, history, favorites,
  downloads, settings, and about.

The Sherpa-ONNX, NLLB, and Piper classes are integration boundaries. They return
typed missing-model results until native runtimes and model files are added.

## Project Layout

```text
lib/
  core/          shared result, logging, routing, DI, theme
  models/        domain models and manifests
  repositories/  orchestration between services and storage
  services/      AI, audio, and local storage boundaries
  ui/            screens and reusable widgets
assets/models/   stt, translation, and tts model locations
docs/            architecture diagrams and module notes
native/          future C++/FFI inference runtime
scripts/         model preparation and build utilities
test/            unit, widget, and integration test roots
```

## Run

```bash
flutter pub get
flutter run -d windows
```

## Verify

```bash
flutter analyze
flutter test
```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
