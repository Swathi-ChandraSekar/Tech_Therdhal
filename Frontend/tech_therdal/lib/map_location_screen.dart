import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapLocationScreen extends StatefulWidget {
  const MapLocationScreen({super.key});

  @override
  State<MapLocationScreen> createState() => _MapLocationScreenState();
}

class _MapLocationScreenState extends State<MapLocationScreen> {
  GoogleMapController? mapController;

  final TextEditingController searchController = TextEditingController();

  // 📍 Chennai default location
  static const LatLng initialPosition = LatLng(13.0827, 80.2707);

  // 🏙️ Ward data (can be replaced by backend later)
  final List<Map<String, dynamic>> wards = [
    {
      "id": 1,
      "name": "Ward 1 - Anna Nagar",
      "position": LatLng(13.083, 80.275),
      "party": "Party A",
      "vote": "58%",
      "issues": "Water supply",
    },
    {
      "id": 2,
      "name": "Ward 2 - T Nagar",
      "position": LatLng(13.078, 80.268),
      "party": "Party B",
      "vote": "62%",
      "issues": "Road damage",
    },
  ];

  // 📌 MARKERS
  Set<Marker> _buildMarkers() {
    return wards.map((ward) {
      return Marker(
        markerId: MarkerId(ward["id"].toString()),
        position: ward["position"],
        infoWindow: InfoWindow(title: ward["name"]),
        onTap: () => _showWardDetails(ward),
      );
    }).toSet();
  }

  // 📋 BOTTOM SHEET DETAILS
  void _showWardDetails(Map<String, dynamic> ward) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ward["name"],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text("Party Majority: ${ward["party"]}"),
              Text("Vote Percentage: ${ward["vote"]}"),
              const SizedBox(height: 8),
              Text(
                "Reported Issue: ${ward["issues"]}",
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "AI Insight:\nThis ward shows moderate political stability with emerging public concerns.",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🧭 UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Map & Location"),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: initialPosition,
              zoom: 12,
            ),
            markers: _buildMarkers(),
            onMapCreated: (controller) {
              mapController = controller;
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),

          // 🔍 SEARCH BAR (UI only – can be connected later)
          Positioned(
            top: 12,
            left: 16,
            right: 16,
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  hintText: "Search ward or location",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
