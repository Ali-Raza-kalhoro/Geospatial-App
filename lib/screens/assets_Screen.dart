import 'package:flutter/material.dart';

class AllAssetsScreen extends StatefulWidget {
  const AllAssetsScreen({super.key});

  @override
  State<AllAssetsScreen> createState() => _AllAssetsScreenState();
}

class _AllAssetsScreenState extends State<AllAssetsScreen> {
  final List<Map<String, String>> properties = const [
    {
      'name': 'THE PENTHOUSE OBSIDIAN',
      'loc': 'Manhattan, NY • Full Floor',
      'price': '\$18,500,000',
      'img': 'https://images.pexels.com/photos/323780/pexels-photo-323780.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'AZURE MARINA VILLA',
      'loc': 'Miami, FL • Private Dock',
      'price': '\$32,000,000',
      'img': 'https://images.pexels.com/photos/1396122/pexels-photo-1396122.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'SKY GARDEN RESIDENCE',
      'loc': 'Singapore • Marina Bay',
      'price': '\$12,400,000',
      'img': 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'THE GOLDEN MILE',
      'loc': 'Marbella, Spain • Beachfront',
      'price': '\$9,200,000',
      'img': 'https://images.pexels.com/photos/1643383/pexels-photo-1643383.jpeg?auto=compress&cs=tinysrgb&w=800'
    },
    {
      'name': 'ZENITH MANOR',
      'loc': 'London, UK • Knightsbridge',
      'price': '\$24,000,000',
      'img': 'https://images.pexels.com/photos/20445164/pexels-photo-20445164.jpeg'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Base layer
      body: Stack(
        children: [
          // 1. Terminal Background Image (Same URL and Fit as Home)
          Positioned.fill(
            child: Image.network(
              'https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(color: Colors.black),
            ),
          ),

          // 2. Overlay Color (Matched exactly to Home Screen's 0.4 opacity)
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildModernHeader(context),
                Expanded(
                  child: ListView.builder(
                    itemCount: properties.length,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _buildLuxuryContainer(
                        index: index,
                        name: properties[index]['name']!,
                        location: properties[index]['loc']!,
                        price: properties[index]['price']!,
                        imageUrl: properties[index]['img']!,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernHeader(BuildContext context) => Padding(
    padding: const EdgeInsets.all(25),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('ESTATE IDENTITY',
              style: TextStyle(
                  letterSpacing: 4,
                  fontSize: 10,
                  color: Color(0xFFD4AF37),
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              const Text('Global Assets',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ]),
        const CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xFFD4AF37),
            child: Icon(Icons.person, color: Colors.black)),
      ],
    ),
  );

  Widget _buildLuxuryContainer({
    required int index,
    required String name,
    required String location,
    required String price,
    required String imageUrl,
  }) {
    return Hero(
      tag: 'property_asset_$index',
      child: Material(
        color: Colors.transparent,
        child: Container(
          height: 320,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.white.withOpacity(0.08), // Slightly more visible glass
              border: Border.all(color: Colors.white.withOpacity(0.12))),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                      child: Image.network(
                        imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.white10,
                          child: const Center(
                            child: Icon(Icons.wifi_off, color: Colors.white24, size: 40),
                          ),
                        ),
                      ),
                    ),
                    Positioned(top: 15, right: 15, child: _buildLiveTag()),
                    Positioned(
                      top: 15,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.5),
                        ),
                        child: const Icon(Icons.favorite_border, color: Color(0xFFD4AF37), size: 18),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            const SizedBox(height: 4),
                            Text(location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.white38, fontSize: 11)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(price,
                          style: const TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 17,
                              fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLiveTag() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.7),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5)),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, color: Colors.red, size: 6),
        SizedBox(width: 6),
        Text("LIVE",
            style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2)),
      ],
    ),
  );
}