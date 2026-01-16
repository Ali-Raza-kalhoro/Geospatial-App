import 'package:flutter/material.dart';
import 'package:geospatial_app/screens/placeholder-screen.dart';
import 'package:geospatial_app/screens/propert_filters.dart';
import 'assets_Screen.dart';

class HomeDashboard extends StatefulWidget {
  final List<Map<String, dynamic>> quickActions;
  const HomeDashboard({super.key, required this.quickActions});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  // Premium High-Res Image Set
  final List<Map<String, String>> _broadcastData = [
    {
      'name': 'ONYX ESTATE',
      'price': '\$14.2M',
      'img': 'https://images.pexels.com/photos/323780/pexels-photo-323780.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'AZURE VILLA',
      'price': '\$32.0M',
      'img': 'https://images.pexels.com/photos/1396122/pexels-photo-1396122.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'SKY PALACE',
      'price': '\$12.5M',
      'img': 'https://images.pexels.com/photos/1571460/pexels-photo-1571460.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'MARINA SUITE',
      'price': '\$8.4M',
      'img': 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
  ];

  void _navigateToModule(String label) {
    Widget destination;
    switch (label) {
      case 'Portfolio': destination = const PlaceholderScreen(title: 'Asset Portfolio'); break;
      case 'Geofence': destination = const PlaceholderScreen(title: 'Geofence Security'); break;
      case 'Vault': destination = const PlaceholderScreen(title: 'Secure Vault'); break;
      case 'Market AI': destination = const PlaceholderScreen(title: 'AI Intelligence'); break;
      default: return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => destination));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dark Terminal Background
        Positioned.fill(
          child: Image.network(
            'https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(color: Colors.black),
          ),
        ),
        Positioned.fill(child: Container(color: Colors.black.withOpacity(0.18))),

        SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildModernHeader(),
              _buildSearchBar(),
              _buildQuickAccessGrid(),
              _buildSectionHeader('LIVE ASSET BROADCAST'),
              _buildHorizontalBroadcastList(),
              _buildSectionHeader('MARKET UPDATES'),
              _buildSmallVerticalCards(),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildModernHeader() => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.all(25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ESTATE IDENTITY', style: TextStyle(letterSpacing: 4, fontSize: 10, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text('Global Terminal', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ]),
          ),
          const CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage('https://images.unsplash.com/photo-1580489944761-15a19d654956?w=150')
          ),
        ],
      ),
    ),
  );

  Widget _buildSearchBar() => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white10)
        ),
        child: TextField(
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Search Terminal...",
            hintStyle: const TextStyle(color: Colors.white38, fontSize: 14),
            prefixIcon: const Icon(Icons.search, color: Color(0xFFD4AF37)),

            // Added Filter Icon Button
            suffixIcon: IconButton(
              icon: const Icon(Icons.tune_rounded, color: Color(0xFFD4AF37), size: 20),
              onPressed: () => _showFilterSheet(context),
            ),

            border: InputBorder.none,
          ),
        ),
      ),
    ),
  );

// Navigation logic to show the filter sheet
  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // Important for the custom background look
      barrierColor: Colors.black54,
      builder: (context) => const PropertyFilterSheet(),
    );
  }
  Widget _buildQuickAccessGrid() => SliverPadding(
    padding: const EdgeInsets.all(20),
    sliver: SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 0.85
      ),
      delegate: SliverChildBuilderDelegate((context, index) => GestureDetector(
        onTap: () => _navigateToModule(widget.quickActions[index]['label']),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), shape: BoxShape.circle),
            child: Icon(widget.quickActions[index]['icon'], color: const Color(0xFFD4AF37), size: 24),
          ),
          const SizedBox(height: 8),
          Text(widget.quickActions[index]['label'], style: const TextStyle(color: Colors.white70, fontSize: 10)),
        ]),
      ), childCount: 4),
    ),
  );

  Widget _buildSectionHeader(String title) => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5)),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AllAssetsScreen())),
            child: const Text("VIEW ALL", style: TextStyle(color: Color(0xFFD4AF37), fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    ),
  );

  // INCREASED SIZE: Horizontal Small Containers
  Widget _buildHorizontalBroadcastList() => SliverToBoxAdapter(
    child: SizedBox(
      height: 200, // Balanced medium size
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        physics: const BouncingScrollPhysics(),
        itemCount: _broadcastData.length,
        itemBuilder: (context, index) {
          return Container(
            width: 160, // Width for the card
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(_broadcastData[index]['img']!, fit: BoxFit.cover),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_broadcastData[index]['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      Text(_broadcastData[index]['price']!, style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    ),
  );

  Widget _buildSmallVerticalCards() => SliverList(
    delegate: SliverChildBuilderDelegate((context, index) => Container(
      height: 100,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10)
      ),
      child: Row(children: [
        ClipRRect(
          borderRadius: const BorderRadius.horizontal(left: Radius.circular(15)),
          child: Image.network(_broadcastData[index % 4]['img']!, width: 100, height: 100, fit: BoxFit.cover),
        ),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SECURE VAULT UPDATE', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 10, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('Asset ID #8829 verification complete.', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
        ),
      ]),
    ), childCount: 5),
  );

}