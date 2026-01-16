import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // --- ECO-LUXURY BACKGROUND ASSETS ---
  final List<String> _natureImages = [
    'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80', // Modern villa with palms
    'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200&q=80', // Luxury house with garden
    'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=1200&q=80', // Glass house with plants
    'https://images.unsplash.com/photo-1600566753190-17f0bb2a6c3e?w=1200&q=80', // Modern architecture & greenery
    'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=1200&q=80', // Exterior with vertical garden
  ];

  int _bgIndex = 0;
  late Timer _bgTimer;

  @override
  void initState() {
    super.initState();
    // Background changes every 6 seconds
    _bgTimer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (mounted) {
        setState(() {
          _bgIndex = (_bgIndex + 1) % _natureImages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _bgTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. DYNAMIC LOOPING BACKGROUND
          AnimatedSwitcher(
            duration: const Duration(seconds: 2),
            child: Container(
              key: ValueKey<int>(_bgIndex),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(_natureImages[_bgIndex]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 2. GRADIENT OVERLAY
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),

          // 3. REGISTRATION FORM
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 50),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('NEW ENTITY', style: TextStyle(letterSpacing: 8, fontSize: 10, color: Color(0xFFD4AF37))),
                        const SizedBox(height: 10),
                        const Text('Register Portfolio', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 30),

                        _regField('Email Address', Icons.email_outlined),
                        const SizedBox(height: 15),
                        _regField('Security Key', Icons.lock_outline, obscure: true),
                        const SizedBox(height: 15),
                        _regField('Confirm Security Key', Icons.lock_reset_rounded, obscure: true),
                        const SizedBox(height: 15),
                        _regField('Mobile Number', Icons.phone_android_outlined),
                        const SizedBox(height: 15),
                        _regField('Country', Icons.public_rounded),

                        const SizedBox(height: 35),

                        // Register Button (Slightly more premium look)
                        InkWell(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Registration Successful. Welcome to Geospatial.')),
                            );
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: double.infinity,
                            height: 55,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFD4AF37), Color(0xFFB8860B)],
                              ),
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFD4AF37).withOpacity(0.3),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
                                )
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'CREATE ACCOUNT',
                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, letterSpacing: 1),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Already have access? Login', style: TextStyle(color: Colors.white54)),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // BACK BUTTON FOR EASY NAVIGATION
          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _regField(String hint, IconData icon, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontSize: 13),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFD4AF37), size: 18),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 12),
        filled: true,
        fillColor: Colors.black.withOpacity(0.3),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD4AF37)),
        ),
      ),
    );
  }
}