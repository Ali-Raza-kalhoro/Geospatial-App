import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:geospatial_app/screens/profile_identify.dart';

import '../Map/advance_searchmap.dart';
import 'home_screen.dart';
import 'market_intelligence.dart';
// Import your screens here


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;

  final List<Map<String, dynamic>> _quickActions = [
    {'icon': Icons.auto_awesome_mosaic_outlined, 'label': 'Portfolio'},
    {'icon': Icons.location_searching_rounded, 'label': 'Geofence'},
    {'icon': Icons.account_balance_wallet_outlined, 'label': 'Vault'},
    {'icon': Icons.analytics_rounded, 'label': 'Market AI'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFF0A0E21),
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedTab,
            children: [
              HomeDashboard(quickActions: _quickActions),
              const AdvancedSearchMap(),
              const MarketIntelligenceView(),
              const ProfileIdentityView(),
            ],
          ),
          _buildNeuralNavBar(),
        ],
      ),
    );
  }

  Widget _buildNeuralNavBar() {
    return Positioned(
      bottom: 25, left: 15, right: 15,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem(Icons.grid_view_rounded, 'Home', 0),
                _navItem(Icons.explore_outlined, 'Maps', 1),
                _navItem(Icons.auto_graph_outlined, 'Stats', 2),
                _navItem(Icons.person_2_outlined, 'User', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    bool isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFD4AF37) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.white54, size: 22),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
            ]
          ],
        ),
      ),
    );
  }
}