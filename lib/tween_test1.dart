import 'package:flutter/material.dart';

class TweenTest1 extends StatefulWidget {
  const TweenTest1({super.key});

  @override
  State<TweenTest1> createState() => _TweenTest1State();
}

class _TweenTest1State extends State<TweenTest1> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 1, end: -0.2),
                duration: const Duration(seconds: 1),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, -200 * value),
                    child: Text("Hello WOrld"),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
