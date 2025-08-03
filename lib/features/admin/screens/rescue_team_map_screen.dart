// FILE: /lib/admin/screens/rescue_team_map_screen.dart
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RescueTeamMapScreen extends StatefulWidget {
  final double latitude;
  final double longitude;

  const RescueTeamMapScreen({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  State<RescueTeamMapScreen> createState() => _RescueTeamMapScreenState();
}

class _RescueTeamMapScreenState extends State<RescueTeamMapScreen> {
  late GoogleMapController _mapController;
  late LatLng _initialPosition;

  @override
  void initState() {
    super.initState();
    _initialPosition = LatLng(widget.latitude, widget.longitude);
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rescue Location")),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 16.0,
        ),
        markers: {
          Marker(
            markerId: const MarkerId("child_location"),
            position: _initialPosition,
            infoWindow: const InfoWindow(title: "Reported Location"),
          ),
        },
      ),
    );
  }
}
