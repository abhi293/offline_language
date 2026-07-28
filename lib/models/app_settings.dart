/// Persisted user settings.
final class AppSettings {
  /// Creates settings.
  const AppSettings({
    this.speechSpeed = 1,
    this.voiceName = 'Default Mandarin',
    this.themeMode = 'system',
    this.logsEnabled = true,
  });

  /// TTS speed multiplier.
  final double speechSpeed;

  /// Preferred local voice.
  final String voiceName;

  /// system, light, or dark.
  final String themeMode;

  /// Enables diagnostic logging.
  final bool logsEnabled;

  /// Serializes for local storage.
  Map<String, Object?> toMap() => {
    'speechSpeed': speechSpeed,
    'voiceName': voiceName,
    'themeMode': themeMode,
    'logsEnabled': logsEnabled,
  };

  /// Deserializes settings.
  static AppSettings fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) {
      return const AppSettings();
    }
    return AppSettings(
      speechSpeed: (map['speechSpeed'] as num?)?.toDouble() ?? 1,
      voiceName: map['voiceName'] as String? ?? 'Default Mandarin',
      themeMode: map['themeMode'] as String? ?? 'system',
      logsEnabled: map['logsEnabled'] as bool? ?? true,
    );
  }
}
