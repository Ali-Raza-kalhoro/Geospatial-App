import 'package:flutter/material.dart';
import 'dart:ui';

class MarketIntelligenceView extends StatefulWidget {
  const MarketIntelligenceView({super.key});

  @override
  State<MarketIntelligenceView> createState() => _MarketIntelligenceViewState();
}

class _MarketIntelligenceViewState extends State<MarketIntelligenceView> {
  double _loanAmount = 750000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Base color
      body: Stack(
        children: [
          // 1. IMAGE BACKGROUND LAYER
          Positioned.fill(
            child: Image.network(
              'https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          // 2. BLUR & DARK OVERLAY LAYER
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0), // Smooth blur
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.1), // Darker at top
                      Colors.black.withOpacity(0.0), // See-through middle
                      Colors.black.withOpacity(0.0), // Darker at bottom
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 3. UI CONTENT LAYER
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(25, 30, 25, 120),
              children: [
                _buildHeader(),
                const SizedBox(height: 30),

                // Analytics Section
                _sectionHeader("PREDICTIVE ANALYTICS", const Color(0xFF4A90E2)),
                const SizedBox(height: 15),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.5,
                  children: [
                    _analysisCard("GROWTH", "88%", Icons.auto_graph, Colors.greenAccent),
                    _analysisCard("DEMAND", "HIGH", Icons.whatshot, Colors.orangeAccent),
                    _analysisCard("RISK", "LOW", Icons.shield_outlined, Colors.blueAccent),
                    _analysisCard("YIELD", "6.4%", Icons.pie_chart_outline, Colors.purpleAccent),
                  ],
                ),

                const SizedBox(height: 35),

                // Mortgage Terminal Section
                _sectionHeader("MORTGAGE TERMINAL", Colors.white38),
                const SizedBox(height: 15),
                _buildMortgageTerminal(),

                const SizedBox(height: 35),

                // Market Velocity Section
                _sectionHeader("MARKET VELOCITY", Colors.white38),
                const SizedBox(height: 15),
                _buildVelocityGraph(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String text, Color color) => Text(
      text,
      style: TextStyle(color: color, letterSpacing: 3, fontSize: 10, fontWeight: FontWeight.bold)
  );

  Widget _buildHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("INTEL", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 2)),
          Text("MARKET DATA TERMINAL", style: TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1.5)),
        ],
      ),
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white10)
        ),
        child: const Icon(Icons.sync_problem_rounded, color: Color(0xFF4A90E2), size: 18),
      )
    ],
  );

  Widget _analysisCard(String title, String val, IconData icon, Color color) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(val, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w900)),
                Text(title, style: const TextStyle(color: Colors.white30, fontSize: 8, fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      ),
    ),
  );

  Widget _buildMortgageTerminal() => Container(
    padding: const EdgeInsets.all(25),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.4),
      borderRadius: BorderRadius.circular(25),
      border: Border.all(color: const Color(0xFF4A90E2).withOpacity(0.3)),
    ),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("EST. MONTHLY", style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1)),
            Text("\$${(_loanAmount * 0.0055).toStringAsFixed(0)}",
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
          ],
        ),
        const SizedBox(height: 20),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: const Color(0xFF4A90E2),
            inactiveTrackColor: Colors.white10,
            thumbColor: Colors.white,
            trackHeight: 2,
          ),
          child: Slider(
            value: _loanAmount,
            min: 100000,
            max: 2000000,
            onChanged: (v) => setState(() => _loanAmount = v),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("LOAN PRINCIPAL", style: TextStyle(color: Colors.white24, fontSize: 9)),
            Text("\$${(_loanAmount / 1000).toStringAsFixed(0)}K", style: const TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    ),
  );

  Widget _buildVelocityGraph() => Container(
    height: 100,
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.3),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white10),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(15, (index) {
        return Container(
          width: 6,
          height: 20.0 + (index * 7 % 60),
          decoration: BoxDecoration(
            color: index > 11 ? const Color(0xFF4A90E2) : Colors.white10,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    ),
  );
}