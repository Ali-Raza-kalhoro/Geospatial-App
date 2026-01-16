import 'dart:math';
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../Registration/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _parallaxController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _glowAnimation;

  final List<String> _luxuryBuildingImages = [
    'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=1200&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1600573472592-401b486b36e3?w=1200&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1518780664697-55e3ad937233?w=1200&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1600585154340-043cd7c4f934?w=1200&auto=format&fit=crop',
  ];

  int _currentImageIndex = 0;
  Timer? _imageTimer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      duration: const Duration(seconds: 16),
      vsync: this,
    )..forward();

    _parallaxController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _fadeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 1.0), weight: 3),
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.8), weight: 1),
    ]).animate(CurvedAnimation(
      parent: _mainController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(begin: 1.2, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.1, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.3, 0.9, curve: Curves.easeInOutSine),
      ),
    );

    _startImageCycle();
    _startParticleAnimation();

    Timer(const Duration(seconds: 15), () {
      if (mounted) {
        _imageTimer?.cancel();
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 1200),
            pageBuilder: (_, __, ___) => const LoginScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic),
                ),
                child: child,
              );
            },
          ),
        );
      }
    });
  }

  void _startImageCycle() {
    _imageTimer = Timer.periodic(const Duration(seconds: 3500), (timer) {
      if (mounted) {
        setState(() {
          _currentImageIndex = (_currentImageIndex + 1) % _luxuryBuildingImages.length;
        });
      }
    });
  }

  void _startParticleAnimation() {
    _parallaxController.repeat();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _parallaxController.dispose();
    _imageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF020408),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // PARALLAX BACKGROUND LAYER
          AnimatedBuilder(
            animation: _parallaxController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, sin(_parallaxController.value * 2 * pi) * 5),
                child: child,
              );
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.8,
                  colors: [
                    const Color(0xFF0F1A30),
                    const Color(0xFF020408),
                  ],
                ),
              ),
            ),
          ),

          // MAIN IMAGE WITH GLOW
          Positioned.fill(
            child: SlideTransition(
              position: _slideAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 2000),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutCubic,
                      ),
                      child: child,
                    );
                  },
                  child: Container(
                    key: ValueKey<int>(_currentImageIndex),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(_luxuryBuildingImages[_currentImageIndex]),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.5),
                          BlendMode.multiply,
                        ),
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.center,
                          radius: 0.8,
                          colors: [
                            Colors.transparent,
                            const Color(0xFF020408).withOpacity(0.8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // GLOW EFFECT
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, child) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.6 + _glowAnimation.value * 0.2,
                      colors: [
                        const Color(0xFFD4AF37).withOpacity(0.1 * _glowAnimation.value),
                        Colors.transparent,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // FLOATING PARTICLES
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _parallaxController,
              builder: (context, child) {
                return CustomPaint(
                  painter: _LuxuryParticlePainter(
                    _parallaxController.value,
                    size,
                    _random,
                  ),
                );
              },
            ),
          ),

          // MAIN CONTENT
          Positioned.fill(
            child: Container(
              padding: const EdgeInsets.all(40),
              child: AnimatedBuilder(
                animation: _mainController,
                builder: (context, child) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ELEGANT LOGO CONTAINER
                      Opacity(
                        opacity: _fadeAnimation.value,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 500),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withOpacity(0.08),
                                Colors.white.withOpacity(0.02),
                              ],
                            ),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5),
                                blurRadius: 40,
                                spreadRadius: 5,
                              ),
                              BoxShadow(
                                color: const Color(0xFFD4AF37).withOpacity(0.15 * _glowAnimation.value),
                                blurRadius: 60,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildAnimatedText(
                                "GEOSPATIAL",
                                48,
                                FontWeight.w800,
                                const Color(0xFFD4AF37),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                "R E A L T Y",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 6,
                                  color: Colors.white.withOpacity(0.9),
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              const SizedBox(height: 30),
                              Container(
                                width: 80,
                                height: 2,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFFD4AF37).withOpacity(0.6),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 60),

                      // ELEGANT PROGRESS
                      Opacity(
                        opacity: _fadeAnimation.value * 0.9,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 180,
                              child: LinearProgressIndicator(
                                value: _mainController.value,
                                backgroundColor: Colors.white.withOpacity(0.05),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  const Color(0xFFD4AF37).withOpacity(0.8),
                                ),
                                minHeight: 2,
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              'Crafting Luxury Spaces',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.6),
                                letterSpacing: 2,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // IMAGE NAVIGATION (Minimal)
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: _fadeAnimation.value * 0.7,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_luxuryBuildingImages.length, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        width: _currentImageIndex == index ? 24 : 6,
                        height: 2,
                        decoration: BoxDecoration(
                          color: _currentImageIndex == index
                              ? const Color(0xFFD4AF37)
                              : Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${_currentImageIndex + 1} / ${_luxuryBuildingImages.length}',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withOpacity(0.5),
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // CORNER DECORATIONS
          Positioned(
            top: 60,
            left: 40,
            child: _buildCornerDecoration(),
          ),
          Positioned(
            top: 60,
            right: 40,
            child: Transform.rotate(
              angle: pi / 2,
              child: _buildCornerDecoration(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedText(String text, double size, FontWeight weight, Color color) {
    return AnimatedBuilder(
      animation: _parallaxController,
      builder: (context, child) {
        final offset = sin(_parallaxController.value * 2 * pi) * 1;
        return Transform.translate(
          offset: Offset(offset, 0),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: size,
              fontWeight: weight,
              letterSpacing: 2,
              color: color,
              fontFamily: 'Montserrat',
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.8),
                  blurRadius: 20,
                  offset: const Offset(2, 2),
                ),
                Shadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 30,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCornerDecoration() {
    return Column(
      children: [
        Container(
          width: 30,
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFD4AF37),
                Colors.transparent,
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 2,
          height: 30,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFD4AF37),
                Colors.transparent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }
}

// ENHANCED PARTICLE PAINTER
class _LuxuryParticlePainter extends CustomPainter {
  final double time;
  final Size size;
  final Random random;

  _LuxuryParticlePainter(this.time, this.size, this.random);

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final particleCount = 15;
    final starPaint = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.05)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    // Draw floating luxury particles
    for (int i = 0; i < particleCount; i++) {
      final baseX = i * (size.width / particleCount) + time * 50;
      final baseY = i * (size.height / particleCount) - time * 100;

      final x = (baseX % size.width).abs();
      final y = (baseY % size.height).abs();

      final pulse = 0.5 + 0.5 * sin(time * 2 * pi + i);
      final radius = 1 + pulse * 2;

      // Glow
      canvas.drawCircle(Offset(x, y), radius * 3, glowPaint);

      // Main particle
      canvas.drawCircle(Offset(x, y), radius, starPaint);

      // Create diamond shape for some particles
      if (i % 3 == 0) {
        final diamondPath = Path();
        diamondPath.moveTo(x, y - radius);
        diamondPath.lineTo(x + radius, y);
        diamondPath.lineTo(x, y + radius);
        diamondPath.lineTo(x - radius, y);
        diamondPath.close();

        canvas.drawPath(diamondPath, starPaint);
      }
    }

    // Draw subtle grid lines
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.02)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    final gridSize = 50;
    for (double x = 0; x < size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LuxuryParticlePainter oldDelegate) =>
      oldDelegate.time != time;
}