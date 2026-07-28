/// Stable error categories that can cross from services into the UI.
enum AppErrorCode {
  /// A required local model file is unavailable.
  missingModel,

  /// A local model file exists but cannot be loaded.
  corruptedModel,

  /// Microphone permission is denied.
  microphoneDenied,

  /// Local storage cannot be opened or written.
  storageUnavailable,

  /// The requested language or pair is unsupported.
  unsupportedLanguage,

  /// The device does not have enough memory for the operation.
  lowMemory,

  /// A model runtime is unavailable.
  inferenceUnavailable,

  /// Unexpected failure.
  unknown,
}

/// A typed application failure that avoids throwing exceptions into widgets.
final class AppError {
  /// Creates an application error.
  const AppError({required this.code, required this.message, this.details});

  /// Machine-readable error category.
  final AppErrorCode code;

  /// Human-readable recovery message.
  final String message;

  /// Optional diagnostic detail for logs.
  final Object? details;
}
