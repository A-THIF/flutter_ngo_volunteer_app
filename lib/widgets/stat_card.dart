import 'package:flutter/material.dart';
import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:visibility_detector/visibility_detector.dart';

class StatCard extends StatefulWidget {
  final int count;
  final String label;
  final Color? numberColor;
  final double? numberFontSize;

  const StatCard({
    required this.count,
    required this.label,
    this.numberColor,
    this.numberFontSize,
    super.key,
  });

  @override
  State<StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<StatCard> {
  double _currentValue = 0;
  bool _hasAnimated = false;

  void _triggerAnimation() {
    if (!_hasAnimated) {
      setState(() {
        _currentValue = widget.count.toDouble();
        _hasAnimated = true;
      });
    }
  }

  /// Helper to format integer with commas (e.g. 31000 -> 31,000)
  String _formatWithCommas(int value) {
    final str = value.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;
      if (count % 3 == 0 && i != 0) buffer.write(',');
    }
    return buffer.toString().split('').reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.label),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.4) {
          _triggerAnimation();
        }
      },
      child: Column(
        children: [
          AnimatedFlipCounter(
            // Since textFormatter not available, we show just the number without commas here
            value: _currentValue,
            textStyle: TextStyle(
              fontSize: widget.numberFontSize ?? 24,
              color: widget.numberColor ?? Colors.black,
              fontWeight: FontWeight.bold,
            ),
            duration: const Duration(seconds: 3),
          ),
          const SizedBox(height: 8),
          Text(
            widget.label,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
