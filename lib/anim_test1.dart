import 'package:flutter/material.dart';
import 'dart:math';

class AnimTest1 extends StatefulWidget {
  const AnimTest1({super.key});

  @override
  State<AnimTest1> createState() => _AnimTest1State();
}

class _AnimTest1State extends State<AnimTest1>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: 0, end: 2 * pi).animate(_controller);

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateZ(_animation.value),
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(color: Colors.redAccent),
              ),
            );
          },
        ),
      ),
    );
  }
}
