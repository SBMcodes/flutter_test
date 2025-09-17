import 'package:flutter/material.dart';

class FlightRoutes extends StatefulWidget {
  const FlightRoutes({super.key});

  @override
  State<FlightRoutes> createState() => _FlightRoutesState();
}

class _FlightRoutesState extends State<FlightRoutes> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).size.height * 0.25,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFE04148), Color(0xFFD85774)],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 20,
              left: 10,
              child: BackButton(color: Colors.white),
            ),
            Positioned(
              left: 10,
              right: 10,
              top: MediaQuery.of(context).size.height * 0.15,
              child: Column(
                children: [
                  RouteItem(dur: Duration(milliseconds: 400)),
                  RouteItem(dur: Duration(milliseconds: 600)),
                  RouteItem(dur: Duration(milliseconds: 800)),
                  RouteItem(dur: Duration(milliseconds: 900)),
                  RouteItem(dur: Duration(milliseconds: 1000)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RouteItem extends StatelessWidget {
  final Duration dur;
  const RouteItem({super.key, required this.dur});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      curve: Curves.decelerate,
      duration: dur,
      tween: Tween(begin: 1.0, end: 0.0),
      child: Card(
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Sahara",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "SHE",
                      style: TextStyle(color: Colors.grey, fontSize: 24),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Icon(Icons.flight, color: Colors.red),
                    Text(
                      "SE2341",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Macao",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "MAC",
                      style: TextStyle(fontSize: 24, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0.0, MediaQuery.of(context).size.height * value),
          child: child!,
        );
      },
    );
  }
}
