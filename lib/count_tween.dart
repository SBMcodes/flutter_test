import 'package:flutter/material.dart';

class CountTween extends StatefulWidget {
  const CountTween({super.key});

  @override
  State<CountTween> createState() => _CountTweenState();
}

class _CountTweenState extends State<CountTween> {
  int _curCounter = 0;
  int? _oldCounter;
  final txtStyle = TextStyle(fontSize: 60);
  int up = -1;

  @override
  Widget build(BuildContext context) {
    if (_oldCounter != null) {
      if (_oldCounter! > _curCounter) {
        up = 1;
      } else {
        up = -1;
      }
    }
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: TweenAnimationBuilder(
            duration: Duration(milliseconds: 200),
            tween: Tween(begin: 0.0, end: 1.0),
            key: ValueKey(_curCounter.toString()),
            builder: (context, value, child) {
              return Stack(
                children: [
                  if (_oldCounter != null)
                    Opacity(
                      opacity: 1 - value,
                      child: Transform.translate(
                        offset: Offset(0, up * (80 * value)),
                        child: Text(_oldCounter.toString(), style: txtStyle),
                      ),
                    ),
                  Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, (-up) * 100 * (1 - value)),
                      child: Text(_curCounter.toString(), style: txtStyle),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        floatingActionButton: GestureDetector(
          onLongPress: () {
            _oldCounter = _curCounter;
            setState(() {
              _curCounter--;
            });
          },
          child: FloatingActionButton(
            onPressed: () {
              _oldCounter = _curCounter;
              setState(() {
                _curCounter++;
              });
            },
            child: Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
