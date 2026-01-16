import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:geospatial_app/Registration/register_screen.dart';

import '../main.dart';
import '../screens/main_screen.dart';
import 'forgot_pasword.dart';

// --- Global Background Assets ---
final List<String> bgImages = [
  'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&q=80',
  'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&q=80',
  'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1200&q=80',
  'https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=1200&q=80',
  'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80',
];

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  int _bgIndex = 0;
  late Timer _bgTimer;
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();

    _bgTimer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (mounted) {
        setState(() {
          _bgIndex = (_bgIndex + 1) % bgImages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _bgTimer.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Engine
          AnimatedSwitcher(
            duration: const Duration(seconds: 2),
            child: Container(
              key: ValueKey<int>(_bgIndex),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(bgImages[_bgIndex]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.55))),

          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      padding: const EdgeInsets.all(35),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        border: Border.all(color: Colors.white.withOpacity(0.15)),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _animateItem(0, const Text('GEOSPATIAL REALTY', style: TextStyle(letterSpacing: 6, fontSize: 11, color: Color(0xFFD4AF37)))),
                          const SizedBox(height: 8),
                          _animateItem(1, const Text('Vault Access', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white))),
                          const SizedBox(height: 35),

                          _animateItem(2, _buildInputField('EMAIL ADDRESS', Icons.email_outlined)),
                          const SizedBox(height: 15),
                          _animateItem(3, _buildInputField('SECURITY KEY', Icons.lock_person_outlined, obscure: true)),

                          // Navigate to Forgot Password
                          _animateItem(4, Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()));
                              },
                              child: Text('Forgot Security Key?', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                            ),
                          )),

                          const SizedBox(height: 15),

                          // RESIZED LOGIN BUTTON
                          _animateItem(5, _buildPrimaryButton('LOGIN', () {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainScreen()));
                          })),

                          const SizedBox(height: 30),
                          _animateItem(6, _buildDivider()),
                          const SizedBox(height: 20),

                          _animateItem(7, Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _socialIcon(Icons.g_mobiledata_rounded),
                              const SizedBox(width: 20),
                              _socialIcon(Icons.facebook_rounded),
                              const SizedBox(width: 20),
                              _socialIcon(Icons.camera_alt_outlined),
                            ],
                          )),

                          const SizedBox(height: 25),

                          // Navigate to Registration
                          _animateItem(8, Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("New Entity?", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13)),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                                },
                                child: const Text('Register Here', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                              ),
                            ],
                          )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- REFINED MEDIUM BUTTON ---
  Widget _buildPrimaryButton(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 180, // Set to a medium fixed width
        height: 50,  // Slightly slimmer for a modern look
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFD4AF37), Color(0xFFB8860B)],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))
          ],
        ),
        child: Center(
          child: Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 14)),
        ),
      ),
    );
  }

  // --- OTHER HELPERS ---
  Widget _animateItem(int index, Widget child) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 150)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildInputField(String hint, IconData icon, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFD4AF37), size: 20),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 12),
        filled: true,
        fillColor: Colors.black.withOpacity(0.3),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFD4AF37))),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
      ),
    );
  }

  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider(color: Colors.white10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text("OR", style: TextStyle(color: Colors.white24, fontSize: 10)),
        ),
        Expanded(child: Divider(color: Colors.white10)),
      ],
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white10),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Icon(icon, color: Colors.white70, size: 24),
    );
  }
}