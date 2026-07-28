import 'package:flutter/material.dart';

/// Large microphone command button.
final class MicrophoneButton extends StatelessWidget {
  /// Creates a microphone button.
  const MicrophoneButton({
    required this.isRecording,
    required this.onPressed,
    super.key,
  });

  /// Whether recording is active.
  final bool isRecording;

  /// Tap callback.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: 104,
      child: FilledButton(
        style: FilledButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: isRecording ? scheme.error : scheme.primary,
        ),
        onPressed: onPressed,
        child: Icon(isRecording ? Icons.stop : Icons.mic, size: 42),
      ),
    );
  }
}
