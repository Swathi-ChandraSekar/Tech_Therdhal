import 'package:flutter/material.dart';

class LocationSelectionScreen extends StatelessWidget {
  const LocationSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Location"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.location_city),
            title: Text("Ward 1 - Anna Nagar"),
            subtitle: Text("Party A | 58%"),
          ),
          ListTile(
            leading: Icon(Icons.location_city),
            title: Text("Ward 2 - T Nagar"),
            subtitle: Text("Party B | 52%"),
          ),
          ListTile(
            leading: Icon(Icons.location_city),
            title: Text("Ward 3 - Velachery"),
            subtitle: Text("Party A | 61%"),
          ),
        ],
      ),
    );
  }
}