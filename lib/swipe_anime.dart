import 'dart:ui';

import 'package:flutter/material.dart';

const _minHeight = 70.0;
const _maxHeight = 350;

class SwipeAnime extends StatefulWidget {
  const SwipeAnime({super.key});

  @override
  State<SwipeAnime> createState() => _SwipeAnimeState();
}

class _SwipeAnimeState extends State<SwipeAnime>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  // late Animation<double> _animation;
  bool _isExpanded = false;
  final Color _cardColor = const Color.fromARGB(255, 222, 222, 222);

  double _curHeight = _minHeight;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    // _animation = Tween<double>(begin: 1.0, end: 0.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(6),
                  child: Container(
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.primaries[index % Colors.primaries.length],
                    ),
                  ),
                );
              },
            ),
            getBottomNavBar(context),
          ],
        ),
        extendBody: true,
      ),
    );
  }

  Widget getBottomNavBar(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final menuWidth = size.width * 0.4;
    return GestureDetector(
      onTap: () {
        if (!_isExpanded) {
          expandIt();
        }
      },
      onVerticalDragUpdate: _isExpanded
          ? (details) {
              setState(() {
                final _newHeight = _curHeight - details.delta.dy;
                _controller.value = _curHeight / _maxHeight;
                _curHeight = _newHeight
                    .clamp(_minHeight, _maxHeight)
                    .toDouble();
              });
            }
          : null,
      onVerticalDragEnd: _isExpanded
          ? (details) {
              if (_curHeight < (_maxHeight / 1.5)) {
                minimizeIt();
              } else {
                expandIt();
              }
            }
          : null,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final value = Curves.linear.transform(_controller.value);

          return Stack(
            children: [
              Positioned(
                left: lerpDouble((size.width / 2) - (menuWidth / 2), 0, value),
                width: lerpDouble(menuWidth, size.width, value),
                bottom: lerpDouble(40, 0, value),
                height: lerpDouble(_minHeight, _curHeight, value),
                child: Container(
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                      bottom: Radius.circular(lerpDouble(20.0, 0.0, value)!),
                    ),
                  ),
                  child: _isExpanded
                      ? Opacity(
                          opacity: _controller.value,
                          child: _buildExpandedContent(),
                        )
                      : _buildMenuContent(),
                ),
              ),
              // Positioned(
              //   left: (size.width / 2) - (menuWidth / 2),
              //   bottom: 40,
              //   width: menuWidth,
              //   height: 80,
              //   child: Container(
              //     decoration: BoxDecoration(
              //       color: Colors.blueGrey,
              //       borderRadius: BorderRadius.vertical(
              //         top: Radius.circular(20),
              //         bottom: Radius.circular(20),
              //       ),
              //     ),
              //     child: !_isExpanded ? _buildMenuContent() : Container(),
              //   ),
              // ),
            ],
          );
        },
      ),
    );
  }

  void expandIt() {
    setState(() {
      _isExpanded = true;
    });
    _curHeight = _maxHeight.toDouble();
    _controller.forward();
  }

  void minimizeIt() {
    setState(() {
      _isExpanded = false;
    });
    _curHeight = _minHeight.toDouble();
    _controller.reverse();
  }

  Widget _buildExpandedContent() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: FittedBox(
        fit: BoxFit.contain,
        child: Column(
          children: [
            Container(
              color: const Color.fromARGB(255, 36, 36, 36),
              width: 80,
              height: 80,
            ),
            const SizedBox(height: 15),
            Text("Century", style: TextStyle(fontSize: 12)),
            const SizedBox(height: 15),
            Text("Tear", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.shuffle),
                Icon(Icons.pause),
                Icon(Icons.playlist_add),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(Icons.shuffle),
        Icon(Icons.pause),
        Icon(Icons.playlist_add),
      ],
    );
  }
}
