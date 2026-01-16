import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geospatial_app/Registration/login_screen.dart';
import 'package:geospatial_app/Registration/register_screen.dart';
import 'package:geospatial_app/screens/main_screen.dart';
import 'package:geospatial_app/screens/splash_screen.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'Map/advance_searchmap.dart';

void main() {
  runApp(const NYCRealEstateApp());
}

class NYCRealEstateApp extends StatelessWidget {
  const NYCRealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0A0E21),
      systemNavigationBarIconBrightness: Brightness.light,
    ));

    return MaterialApp(
      title: 'NYC Mirror Realty',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.white,
        fontFamily: 'Inter',
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00BCD4),
          secondary: Color(0xFF2196F3),
          background: Color(0xFF0A0E21),
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/main': (context) => const MainScreen(),
      },
    );
  }
}

