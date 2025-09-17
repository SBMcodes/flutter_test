import 'dart:math';

import 'package:flutter/material.dart';

// https://www.youtube.com/watch?v=3mwhN4f_jXc&list=PPSV

class Compass extends StatefulWidget {
  const Compass({super.key});

  @override
  State<Compass> createState() => _CompassState();
}

class _CompassState extends State<Compass> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: CustomPaint(
          size: size,
          painter: CompassViewPainter(color: Colors.grey),
        ),
      ),
    );
  }
}

typedef CardinalityMap = Map<num, String>;

extension on num {
  double toRadians() => this * pi / 180;
}

class CompassViewPainter extends CustomPainter {
  final Color color;
  final int majorTickerCount, minorTickerCount;
  CardinalityMap cardinalityMap;

  CompassViewPainter({
    super.repaint,
    required this.color,
    this.majorTickerCount = 18,
    this.minorTickerCount = 90,
    this.cardinalityMap = const {0: 'N', 90: 'E', 180: 'S', 270: 'W'},
  });

  late final majorScalePaint = Paint()
    ..style = PaintingStyle.stroke
    ..color = color
    ..strokeWidth = 2.0;
  late final minorScalePaint = Paint()
    ..style = PaintingStyle.stroke
    ..color = color.withOpacity(0.7)
    ..strokeWidth = 1.0;

  late final majorScaleStyle = TextStyle(color: color, fontSize: 12);

  late final cardinalityStyle = TextStyle(
    color: Colors.black,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  late final _majorTicks = _layoutScale(majorTickerCount);
  late final _minorTicks = _layoutScale(minorTickerCount);
  late final _textAngleDegree = _layoutAngleScale(_majorTicks);

  @override
  void paint(Canvas canvas, Size size) {
    const origin = Offset.zero;
    final center = size.center(origin);
    final radius = size.width / 2;

    final majorTickLength = size.width * 0.08;
    final minorTickLength = size.width * 0.055;

    canvas.save();

    for (final angle in _majorTicks) {
      final tickStart = Offset.fromDirection(
        _correctAngle(angle).toRadians(),
        radius,
      );
      final tickEnd = Offset.fromDirection(
        _correctAngle(angle).toRadians(),
        radius - majorTickLength,
      );

      canvas.drawLine(center + tickStart, center + tickEnd, majorScalePaint);
    }

    for (final angle in _minorTicks) {
      final tickStart = Offset.fromDirection(
        _correctAngle(angle).toRadians(),
        radius,
      );
      final tickEnd = Offset.fromDirection(
        _correctAngle(angle).toRadians(),
        radius - minorTickLength,
      );

      canvas.drawLine(center + tickStart, center + tickEnd, minorScalePaint);
    }

    for (final angle in _textAngleDegree) {
      final textPainter = TextSpan(
        text: angle.toStringAsFixed(0),
        style: majorScaleStyle,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }

  List<double> _layoutScale(int ticks) {
    final scale = 360 / ticks;
    return List.generate(ticks, (index) => index * scale);
  }

  List<double> _layoutAngleScale(List<double> ticks) {
    List<double> angle = [];
    for (var i = 0; i < ticks.length; i++) {
      if (i == ticks.length - 1) {
        double degreeVal = (ticks[i] + 360) / 2;
        angle.add(degreeVal);
      } else {
        double degreeVal = (ticks[i] + ticks[i + 1]) / 2;
        angle.add(degreeVal);
      }
    }

    return angle;
  }

  double _correctAngle(double angle) {
    return angle - 90;
  }
}
