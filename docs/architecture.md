# Offline Translator Architecture

## Modules

The app follows Clean Architecture boundaries:

```mermaid
flowchart TD
  UI[Presentation: screens and widgets]
  Controllers[Business logic: Riverpod controllers]
  Repositories[Data layer: repositories]
  Services[AI and platform service interfaces]
  Storage[Hive local storage]
  Native[Native inference through FFI]
  Assets[Offline model assets]

  UI --> Controllers
  Controllers --> Repositories
  Repositories --> Services
  Repositories --> Storage
  Services --> Native
  Native --> Assets
```

## Translation Pipeline

```mermaid
sequenceDiagram
  participant User
  participant UI as Home Screen
  participant Controller as HomeController
  participant Repo as TranslationRepository
  participant STT as SpeechRecognizer
  participant MT as Translator
  participant PY as PinyinGenerator
  participant TTS as SpeechSynthesizer
  participant DB as Hive Storage

  User->>UI: Record or type speech
  UI->>Controller: translate
  Controller->>Repo: translateText
  Repo->>MT: translate text
  Repo->>PY: generate pinyin when target is Mandarin
  Repo->>DB: save history entry
  UI->>TTS: play translated speech
```

## Initialization

```mermaid
sequenceDiagram
  participant Main
  participant Storage as HiveLocalStorageService
  participant Riverpod as ProviderScope
  participant Router as GoRouter

  Main->>Storage: initialize
  Storage-->>Main: Result<void>
  Main->>Riverpod: override storage provider
  Riverpod->>Router: build MaterialApp.router
```

## Extension Points

Speech recognition, translation, speech synthesis, pinyin generation, audio
capture, storage, and model manifests are all injected behind interfaces. Future
language pairs and model engines should add implementations without rewriting
screens.
