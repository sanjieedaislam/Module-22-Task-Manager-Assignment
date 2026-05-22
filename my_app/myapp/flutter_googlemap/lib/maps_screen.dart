import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapsScreen extends StatelessWidget {
  const MapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Map")),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(23.8103, 90.4125), // Dhaka
          initialZoom: 15.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

            userAgentPackageName: 'com.assignment.map.tracker',
          ),
        ],
      ),
    );
  }
}
