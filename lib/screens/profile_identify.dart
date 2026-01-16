import 'package:flutter/material.dart';
import 'dart:ui';

class ProfileIdentityView extends StatelessWidget {
  const ProfileIdentityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. BLURRED CITY BACKGROUND (Consistency with Intel View)
          Positioned.fill(
            child: Image.network(
              'https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
              child: Container(color: Colors.black.withOpacity(0.2)),
            ),
          ),

          // 2. PROFILE CONTENT
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(25, 40, 25, 120),
              children: [
                _buildIdentityHeader(),
                const SizedBox(height: 35),

                // PERFORMANCE METRICS (New Feature)
                _buildSystemMetrics(),
                const SizedBox(height: 35),

                const Text("COMMAND CENTER",
                    style: TextStyle(color: Color(0xFF4A90E2), letterSpacing: 3, fontSize: 10, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),

                _adminTile(context, Icons.radar_rounded, "Lead Management", "4 Active Signals", Colors.greenAccent),
                _adminTile(context, Icons.add_moderator_rounded, "Inventory Control", "24 Assets Online", Colors.blueAccent),
                _adminTile(context, Icons.auto_awesome_motion_rounded, "Neural Saved Items", "12 Targets", Colors.purpleAccent),
                _adminTile(context, Icons.settings_suggest_rounded, "Terminal Config", "System Preferences", Colors.white38),

                const SizedBox(height: 20),

                // LOGOUT BUTTON
                _buildLogoutButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentityHeader() => Column(
    children: [
      Stack(
        alignment: Alignment.center,
        children: [
          // Glowing ring
          Container(
            width: 110, height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF4A90E2).withOpacity(0.5), width: 2),
            ),
          ),
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage('https://images.pexels.com/photos/764529/pexels-photo-764529.jpeg'),
          ),
          // Online Status Dot
          Positioned(
            bottom: 5, right: 5,
            child: Container(
              width: 18, height: 18,
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 3),
              ),
            ),
          )
        ],
      ),
      const SizedBox(height: 15),
      const Text("ESTATE ADMIN",
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
      const Text("LEVEL 4 ACCESS • NEW YORK",
          style: TextStyle(color: Color(0xFF4A90E2), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
    ],
  );

  Widget _buildSystemMetrics() => Row(
    children: [
      _metricSmall("DEALS", "12"),
      const SizedBox(width: 15),
      _metricSmall("REVENUE", "\$4.2M"),
      const SizedBox(width: 15),
      _metricSmall("RANK", "TOP 5"),
    ],
  );

  Widget _metricSmall(String label, String val) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(color: Colors.white24, fontSize: 8, fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );

  Widget _adminTile(BuildContext context, IconData icon, String title, String subtitle, Color color) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.03),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white.withOpacity(0.05)),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white30, fontSize: 10)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 14),
      onTap: () {},
    ),
  );

  Widget _buildLogoutButton(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 20),
    child: InkWell(
      onTap: () {
        // NAVIGATE TO LOGIN (Ensure you have a route named '/login' or similar)
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      },
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
          color: Colors.redAccent.withOpacity(0.05),
        ),
        child: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.power_settings_new_rounded, color: Colors.redAccent, size: 20),
              SizedBox(width: 12),
              Text("TERMINATE SESSION",
                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12)),
            ],
          ),
        ),
      ),
    ),
  );
}