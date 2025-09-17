import 'package:flutter/material.dart';
import 'package:test_2/flights_app/flight_form.dart';
import 'package:test_2/flights_app/flight_timeline.dart';

class FlightsApp extends StatefulWidget {
  const FlightsApp({super.key});

  @override
  State<FlightsApp> createState() => _FlightsAppState();
}

enum FlightView { form, timeline }

class _FlightsAppState extends State<FlightsApp> {
  FlightView flightView = FlightView.form;

  void _onFlightPressed() {
    setState(() {
      flightView = FlightView.timeline;
    });
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = MediaQuery.of(context).size.height * 0.32;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: 0,
              right: 0,
              height: headerHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFE04148), Color(0xFFD85774)],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Text(
                        "Air Asia",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          HeaderButton(title: "One Way", selected: true),
                          HeaderButton(title: "Round", selected: false),
                          HeaderButton(title: "MultiCity", selected: false),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              top: headerHeight / 2,
              bottom: 0,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TabButton(title: "Flight", selected: true),
                        ),
                        Expanded(
                          child: TabButton(title: "Train", selected: false),
                        ),
                        Expanded(
                          child: TabButton(title: "Bus", selected: false),
                        ),
                      ],
                    ),

                    Expanded(
                      child: flightView == FlightView.form
                          ? FlightForm(
                              onTap: () {
                                _onFlightPressed();
                              },
                            )
                          : FlightTimeline(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String title;
  final bool selected;

  const TabButton({super.key, required this.title, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            title,
            style: TextStyle(color: selected ? Colors.black : Colors.grey),
          ),
        ),
        Container(color: selected ? Colors.red : Colors.grey, height: 2),
      ],
    );
  }
}

class HeaderButton extends StatelessWidget {
  final String title;
  final bool selected;

  const HeaderButton({super.key, required this.title, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
        border: Border.all(color: Colors.white),
        color: !selected ? null : Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
        child: Center(
          child: Text(
            title.toUpperCase(),
            style: TextStyle(color: selected ? Colors.red : Colors.white),
          ),
        ),
      ),
    );
  }
}
