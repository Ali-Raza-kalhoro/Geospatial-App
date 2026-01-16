import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';

class PropertyFilterSheet extends StatefulWidget {
  const PropertyFilterSheet({super.key});
  @override
  State<PropertyFilterSheet> createState() => _PropertyFilterSheetState();
}

class _PropertyFilterSheetState extends State<PropertyFilterSheet> with SingleTickerProviderStateMixin {
  RangeValues _priceRange = const RangeValues(2000000, 8000000);
  int _beds = 3;
  final List<String> _selectedPois = ["Metro"];

  // Elite Colors
  final Color _accentColor = const Color(0xFF2C3E50); // Slate Chrome
  final Color _highlightColor = const Color(0xFF4A90E2); // Cyber Blue highlight

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.72,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // 1. HOME SCREEN BACKGROUND
          Positioned.fill(
            child: Image.network(
              'https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          // 2. ULTRA-DARK GRADIENT OVERLAY
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.17),
                    Colors.black.withOpacity(0.2),
                  ],
                ),
              ),
            ),
          ),

          // 3. BLUR LAYER
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: Container(color: Colors.transparent),
            ),
          ),

          // 4. CONTENT
          SafeArea(
            child: Column(
              children: [
                _buildCompactHandle(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        _buildMinimalHeader(),
                        const SizedBox(height: 30),

                        _buildSectionHeader(Icons.payments_outlined, "PRICE PARAMETERS"),
                        _buildGlassSlider(),

                        const SizedBox(height: 35),

                        _buildSectionHeader(Icons.bed_outlined, "UNIT CAPACITY"),
                        _buildCompactBedSelector(),

                        const SizedBox(height: 35),

                        _buildSectionHeader(Icons.radar, "PROXIMITY RADAR"),
                        _buildModernTags(),
                      ],
                    ),
                  ),
                ),
                _buildPremiumButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactHandle() => Container(
    margin: const EdgeInsets.only(top: 12, bottom: 8),
    width: 35,
    height: 3,
    decoration: BoxDecoration(
      color: Colors.white10,
      borderRadius: BorderRadius.circular(10),
    ),
  );

  Widget _buildMinimalHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text("FILTER ENGINE",
          style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 4)),
      IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.close, color: Colors.white38, size: 18),
      )
    ],
  );

  Widget _buildSectionHeader(IconData icon, String title) => Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Row(
      children: [
        Icon(icon, color: _highlightColor.withOpacity(0.6), size: 14),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
      ],
    ),
  );

  Widget _buildGlassSlider() => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _valText("\$${(_priceRange.start / 1000000).toStringAsFixed(1)}M"),
          Icon(Icons.arrow_forward_ios, color: _highlightColor.withOpacity(0.4), size: 10),
          _valText("\$${(_priceRange.end / 1000000).toStringAsFixed(1)}M"),
        ],
      ),
      SliderTheme(
        data: SliderThemeData(
          trackHeight: 1.5,
          activeTrackColor: _highlightColor,
          inactiveTrackColor: Colors.white10,
          thumbColor: Colors.white,
          rangeThumbShape: const RoundRangeSliderThumbShape(enabledThumbRadius: 5),
          overlayColor: _highlightColor.withOpacity(0.1),
        ),
        child: RangeSlider(
          values: _priceRange,
          max: 20000000,
          onChanged: (v) {
            HapticFeedback.selectionClick();
            setState(() => _priceRange = v);
          },
        ),
      ),
    ],
  );

  Widget _buildCompactBedSelector() => Row(
    children: List.generate(5, (i) {
      bool active = _beds == i + 1;
      return Expanded(
        child: GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            setState(() => _beds = i + 1);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: active ? LinearGradient(
                colors: [_accentColor, const Color(0xFF1A1F2C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ) : null,
              color: active ? null : Colors.white.withOpacity(0.02),
              border: Border.all(
                color: active ? _highlightColor.withOpacity(0.3) : Colors.white.withOpacity(0.05),
              ),
              boxShadow: active ? [
                BoxShadow(color: _highlightColor.withOpacity(0.1), blurRadius: 10)
              ] : [],
            ),
            child: Center(
              child: Text("${i + 1}",
                  style: TextStyle(
                      color: active ? Colors.white : Colors.white38,
                      fontWeight: FontWeight.bold,
                      fontSize: 14
                  )),
            ),
          ),
        ),
      );
    }),
  );

  Widget _buildModernTags() => Wrap(
    spacing: 8,
    runSpacing: 10,
    children: ["Metro", "School", "Gym", "Beach", "Mall"].map((tag) {
      bool selected = _selectedPois.contains(tag);
      return GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() {
            selected ? _selectedPois.remove(tag) : _selectedPois.add(tag);
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? _accentColor.withOpacity(0.4) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? _highlightColor.withOpacity(0.5) : Colors.white10,
            ),
          ),
          child: Text(tag,
              style: TextStyle(
                  color: selected ? Colors.white : Colors.white24,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal
              )),
        ),
      );
    }).toList(),
  );

  Widget _buildPremiumButton() => Padding(
    padding: const EdgeInsets.fromLTRB(30, 10, 30, 30),
    child: GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        Navigator.pop(context);
      },
      child: Container(
        height: 62,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          // Mirror-like Obsidian Gradient
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0D1117), // Deep Obsidian
              Color(0xFF1A1F2C), // Midnight Blue
              Color(0xFF3E4A59), // Mirror Reflection (Slate Highlight)
              Color(0xFF1A1F2C),
              Color(0xFF0D1117),
            ],
            stops: [0.0, 0.3, 0.5, 0.7, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: _highlightColor.withOpacity(0.1),
              blurRadius: 30,
              spreadRadius: -5,
            )
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: const Center(
          child: Text(
            "APPLY GLOBAL FILTERS",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _valText(String t) => Text(t,
      style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w200,
          letterSpacing: 1
      ));
}