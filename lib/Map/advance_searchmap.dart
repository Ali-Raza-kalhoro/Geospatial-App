import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui';

// Ensure this file exists in your project
import '../screens/propert_filters.dart';

class AdvancedSearchMap extends StatefulWidget {
  const AdvancedSearchMap({super.key});

  @override
  State<AdvancedSearchMap> createState() => _AdvancedSearchMapState();
}

class _AdvancedSearchMapState extends State<AdvancedSearchMap> {
  GoogleMapController? _mapController;
  final LatLng _center = const LatLng(40.7128, -74.0060);
  MapType _currentMapType = MapType.normal;

  // High-end Dark Map Style
  final String _mapStyle = '''[
    {"elementType": "geometry", "stylers": [{"color": "#1a1f2c"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
    {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#0d1117"}]}
  ]''';

  final Set<Marker> _markers = {
    Marker(
        markerId: const MarkerId('1'),
        position: const LatLng(40.7150, -74.0020),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure)),
    Marker(
        markerId: const MarkerId('2'),
        position: const LatLng(40.7100, -74.0100),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure)),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      body: Stack(
        children: [
          // 1. THE MAP LAYER
          GoogleMap(
            onMapCreated: (controller) {
              _mapController = controller;
              _mapController?.setMapStyle(_mapStyle);
            },
            initialCameraPosition: CameraPosition(target: _center, zoom: 14.0),
            mapType: _currentMapType,
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            compassEnabled: false,
          ),

          // 2. THE GLASS SEARCH BAR
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 20,
            right: 20,
            child: _buildGlassSearchBar(),
          ),

          // 3. SIDE UTILITY CONTROLS
          Positioned(
            top: 140,
            right: 15,
            child: Column(
              children: [
                _mapBtn(Icons.layers_outlined, () => _toggleMapType()),
                _mapBtn(Icons.my_location, () {}),
                _mapBtn(Icons.radar, () {}, isPulse: true),
              ],
            ),
          ),

          // 4. COMPACT PROPERTY DOCK (Positioned above bottom app bar)
          Positioned(
            bottom: 110,
            left: 0,
            right: 0,
            child: _buildPropertyDock(),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassSearchBar() => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        height: 55,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Color(0xFF4A90E2), size: 20),
            const SizedBox(width: 12),
            const Expanded(
              child: TextField(
                style: TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: "Search properties...",
                  hintStyle: TextStyle(color: Colors.white38),
                  border: InputBorder.none,
                ),
              ),
            ),
            const VerticalDivider(color: Colors.white10, indent: 15, endIndent: 15),
            IconButton(
              icon: const Icon(Icons.tune_rounded, color: Colors.white70, size: 20),
              onPressed: () => _showFilterSheet(context),
            )
          ],
        ),
      ),
    ),
  );

  Widget _buildPropertyDock() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Padding(
        padding: EdgeInsets.only(left: 25, bottom: 8),
        child: Text(
          "FEATURED ASSETS",
          style: TextStyle(
              color: Color(0xFF4A90E2),
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 2
          ),
        ),
      ),
      SizedBox(
        height: 80, // Compact size
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: 4,
          itemBuilder: (context, index) => _buildSmallCard(),
        ),
      ),
    ],
  );

  Widget _buildSmallCard() => Container(
    width: 230,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: const Color(0xFF1A1F2C).withOpacity(0.95),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.white.withOpacity(0.1)),
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            'https://images.pexels.com/photos/106399/pexels-photo-106399.jpeg',
            width: 68,
            height: 68,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("\$2.8M", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              const Text("Skyline Apts", style: TextStyle(color: Colors.white60, fontSize: 10), maxLines: 1),
              const SizedBox(height: 4),
              Row(
                children: const [
                  Icon(Icons.king_bed_rounded, color: Color(0xFF4A90E2), size: 12),
                  SizedBox(width: 4),
                  Text("3", style: TextStyle(color: Colors.white38, fontSize: 9)),
                  SizedBox(width: 8),
                  Icon(Icons.square_foot_rounded, color: Color(0xFF4A90E2), size: 12),
                  SizedBox(width: 4),
                  Text("1.2k", style: TextStyle(color: Colors.white38, fontSize: 9)),
                ],
              )
            ],
          ),
        ),
      ],
    ),
  );

  Widget _mapBtn(IconData icon, VoidCallback onTap, {bool isPulse = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F2C).withOpacity(0.9),
          shape: BoxShape.circle,
          border: Border.all(color: isPulse ? const Color(0xFF4A90E2).withOpacity(0.5) : Colors.white10),
          boxShadow: isPulse ? [BoxShadow(color: const Color(0xFF4A90E2).withOpacity(0.2), blurRadius: 10, spreadRadius: 2)] : [],
        ),
        child: Icon(icon, color: isPulse ? const Color(0xFF4A90E2) : Colors.white70, size: 18),
      ),
    ),
  );

  void _toggleMapType() {
    setState(() {
      _currentMapType = _currentMapType == MapType.normal ? MapType.satellite : MapType.normal;
    });
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PropertyFilterSheet(),
    );
  }
}