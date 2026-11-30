import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Visual waveform placeholder — real TTS wiring left as TODO.
class AudioWaveform extends StatefulWidget {
  const AudioWaveform({
    super.key,
    this.isPlaying = false,
    this.barCount = 32,
    this.height = 48,
  });

  final bool isPlaying;
  final int barCount;
  final double height;

  @override
  State<AudioWaveform> createState() => _AudioWaveformState();
}

class _AudioWaveformState extends State<AudioWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<double> _seeds;

  @override
  void initState() {
    super.initState();
    final rng = math.Random(42);
    _seeds = List.generate(widget.barCount, (_) => 0.25 + rng.nextDouble() * 0.75);
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (widget.isPlaying) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant AudioWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isPlaying && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final indices = List.generate(widget.barCount, (i) => i);
        if (isRtl) {
          indices.replaceRange(0, indices.length, indices.reversed);
        }
        return SizedBox(
          height: widget.height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (final i in indices)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(horizontal: 1),
                    child: Align(
                      alignment: Alignment.center,
                      child: Builder(
                        builder: (context) {
                          final wave = widget.isPlaying
                              ? (math.sin((_controller.value * math.pi * 2) + i * 0.45)
                                          .abs() *
                                      0.55) +
                                  _seeds[i] * 0.45
                              : _seeds[i] * 0.45;
                          return Container(
                            height: widget.height * wave.clamp(0.15, 1.0),
                            decoration: BoxDecoration(
                              color: colors.waveform.withValues(
                                alpha: widget.isPlaying ? 0.95 : 0.45,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
