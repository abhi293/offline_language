import 'package:flutter/material.dart';

/// Lightweight recording waveform placeholder.
final class AnimatedWaveform extends StatefulWidget {
  /// Creates a waveform.
  const AnimatedWaveform({required this.active, super.key});

  /// Whether the waveform should animate.
  final bool active;

  @override
  State<AnimatedWaveform> createState() => _AnimatedWaveformState();
}

final class _AnimatedWaveformState extends State<AnimatedWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(12, (index) {
              final factor = widget.active
                  ? 0.25 + ((_controller.value + index / 12) % 1) * 0.75
                  : 0.25;
              return Container(
                width: 4,
                height: 36 * factor,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
