import 'package:flutter/material.dart';

// ignore: camel_case_types
class Slider_widget extends StatelessWidget {
  const Slider_widget({
    super.key,
    required double tipPercent,
    required this.onChanged,
  }) : _tipPercent = tipPercent;

  final double _tipPercent;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _tipPercent,
      min: 0,
      max: 1,
      divisions: 5,
      label: '${(_tipPercent * 100).round()}%',
      onChanged: onChanged,
    );
  }
}