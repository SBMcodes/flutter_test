import 'package:flutter/material.dart';
import 'package:test_2/flights_app/flight_routes.dart';

const _airplaneSize = 40.0;
const _dotSize = 18.0;
const _cardAnimationDuration = 200;

class FlightTimeline extends StatefulWidget {
  const FlightTimeline({super.key});

  @override
  State<FlightTimeline> createState() => _FlightTimelineState();
}

const baseAnimeTime = 200;

class _FlightTimelineState extends State<FlightTimeline> {
  bool animated = false, animateCards = false, animateButtons = false;

  void initAnimations() async {
    await Future.delayed(Duration(milliseconds: 50), () {
      setState(() {
        animated = true;
      });
    });
    await Future.delayed(Duration(milliseconds: 1200));
    setState(() {
      animateCards = true;
    });
    await Future.delayed(Duration(milliseconds: 500));
    setState(() {
      animateButtons = true;
    });
  }

  void _onRoutePressed() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(opacity: animation, child: FlightRoutes());
        },
      ),
    );
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      initAnimations();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final lineCenter = (constraints.maxWidth / 2) - (_airplaneSize / 2);
        final dotCenter = (constraints.maxWidth / 2) - (_dotSize / 2);
        return Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: baseAnimeTime),
              left: lineCenter,
              top: animated ? 20 : (constraints.maxHeight - _airplaneSize - 10),
              bottom: 0,
              child: AircraftAndLine(),
            ),
            AnimatedPositioned(
              duration: Duration(milliseconds: baseAnimeTime + 200),
              right: dotCenter,
              top: animated ? 80 : constraints.maxHeight,
              child: TimelineDot(
                selected: true,
                showCard: animateCards,
                animDur: Duration(milliseconds: _cardAnimationDuration),
              ),
            ),
            AnimatedPositioned(
              duration: Duration(milliseconds: baseAnimeTime + 400),
              left: dotCenter,
              top: animated ? 160 : constraints.maxHeight,
              child: TimelineDot(
                selected: false,
                isLeft: false,
                showCard: animateCards,
                animDur: Duration(milliseconds: _cardAnimationDuration * 2),
              ),
            ),
            AnimatedPositioned(
              duration: Duration(milliseconds: baseAnimeTime + 600),
              right: dotCenter,
              top: animated ? 260 : constraints.maxHeight,
              child: TimelineDot(
                selected: false,
                showCard: animateCards,
                animDur: Duration(milliseconds: _cardAnimationDuration * 3),
              ),
            ),
            AnimatedPositioned(
              duration: Duration(milliseconds: baseAnimeTime + 700),
              left: dotCenter,
              top: animated ? 340 : constraints.maxHeight,
              child: TimelineDot(
                selected: false,
                isLeft: false,
                showCard: animateCards,
                animDur: Duration(milliseconds: _cardAnimationDuration * 4),
              ),
            ),
            if (animateButtons)
              Align(
                alignment: Alignment.bottomCenter,
                child: TweenAnimationBuilder(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 300),
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child!);
                  },
                  child: FloatingActionButton(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: CircleBorder(),
                    onPressed: () {
                      _onRoutePressed();
                    },
                    child: Icon(Icons.check),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class AircraftAndLine extends StatelessWidget {
  const AircraftAndLine({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _airplaneSize.toDouble(),
      child: Column(
        children: [
          Icon(Icons.flight, color: Colors.red, size: _airplaneSize.toDouble()),
          Expanded(child: Container(width: 5, color: Colors.grey.shade300)),
        ],
      ),
    );
  }
}

class TimelineDot extends StatefulWidget {
  const TimelineDot({
    super.key,
    required this.selected,
    this.showCard = false,
    this.isLeft = true,
    required this.animDur,
  });
  final bool selected, showCard, isLeft;
  final Duration animDur;

  @override
  State<TimelineDot> createState() => _TimelineDotState();
}

class _TimelineDotState extends State<TimelineDot> {
  bool animated = false;

  void _animateWithDelay() async {
    if (widget.showCard) {
      await Future.delayed(widget.animDur);
      setState(() {
        animated = true;
      });
    }
  }

  @override
  void didUpdateWidget(covariant TimelineDot oldWidget) {
    _animateWithDelay();
    super.didUpdateWidget(oldWidget);
  }

  Widget _buildContainer() {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: _cardAnimationDuration),
      builder: (context, value, child) {
        return Transform.scale(
          alignment: widget.isLeft
              ? Alignment.centerRight
              : Alignment.centerLeft,
          scale: value,
          child: child!,
        );
      },
      child: Container(
        color: Colors.grey.shade200,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text("JFK + ORY"),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (widget.showCard && widget.isLeft) ...[
          _buildContainer(),
          Container(width: 10, height: 1, color: Colors.grey.shade400),
        ],
        Container(
          width: _dotSize,
          height: _dotSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(3),
            child: CircleAvatar(
              backgroundColor: widget.selected ? Colors.red : Colors.green,
            ),
          ),
        ),
        if (widget.showCard && !widget.isLeft) ...[
          Container(width: 10, height: 1, color: Colors.grey.shade400),
          _buildContainer(),
        ],
      ],
    );
  }
}
