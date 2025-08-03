// FILE: lib/citizen/screens/map_view_screen.dart
import 'package:flutter/material.dart';

class MapViewScreen extends StatelessWidget {
  const MapViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Map View")),
      body: const Center(
        child: Text("Map of reported locations will be shown here."),
      ),
    );
  }
}
