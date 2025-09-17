import 'package:flutter/material.dart';

class FlightForm extends StatefulWidget {
  final VoidCallback onTap;

  const FlightForm({super.key, required this.onTap});

  @override
  State<FlightForm> createState() => _FlightFormState();
}

class _FlightFormState extends State<FlightForm> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.flight_takeoff, color: Colors.red),
              const SizedBox(width: 20),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(labelText: "From"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.flight_land, color: Colors.red),
              const SizedBox(width: 20),
              Expanded(
                child: TextField(decoration: InputDecoration(labelText: "To")),
              ),
            ],
          ),
          Spacer(),
          FloatingActionButton(
            onPressed: widget.onTap,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: CircleBorder(),
            child: Icon(Icons.multiline_chart),
          ),
        ],
      ),
    );
  }
}
