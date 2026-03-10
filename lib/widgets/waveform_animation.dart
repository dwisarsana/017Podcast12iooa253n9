import 'package:flutter/cupertino.dart';
import 'dart:math' as math;
import '../theme/colors.dart';

class WaveformAnimation extends StatefulWidget {
  final double width;
  final double height;
  final Color color;

  const WaveformAnimation({
    super.key,
    required this.width,
    required this.height,
    this.color = AppColors.broadcastPurple,
  });

  @override
  State<WaveformAnimation> createState() => _WaveformAnimationState();
}

class _WaveformAnimationState extends State<WaveformAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final int _barCount = 8;
  final math.Random _random = math.Random();
  late List<double> _targetHeights;
  late List<double> _currentHeights;

  @override
  void initState() {
    super.initState();
    _currentHeights = List.generate(_barCount, (_) => 0.1);
    _targetHeights = List.generate(_barCount, (_) => _random.nextDouble());

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _currentHeights = List.from(_targetHeights);
          _targetHeights = List.generate(_barCount, (_) => _random.nextDouble());
          _controller.forward(from: 0.0);
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(_barCount, (index) {
          final heightFactor = _currentHeights[index] +
              (_targetHeights[index] - _currentHeights[index]) * _controller.value;

          return Container(
            width: widget.width / _barCount * 0.6,
            height: widget.height * (0.2 + heightFactor * 0.8), // Min 20% height
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(20),
            ),
          );
        }),
      ),
    );
  }
}
