import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/constants/assets.dart';
import '../../../../core/constants/colors.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () => context.go(Routes.login));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Gradient pe tot ecranul
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.top, AppColors.bottom],
              ),
            ),
          ),

          /// Silueta orasului jos (optional, dar arata ca in Figma)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SizedBox(
              height: 220, // schimbă 180-280 până arată cum vrei
              child: Opacity(
                opacity: 0.18,
                child: Image.asset(
                  Assets.city,
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          /// Continut centrat: icon + text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Iconita
                Image.asset(
                  Assets.parksenseIcon,
                  width: 110,
                  height: 110,
                ),

                const SizedBox(height: 18),

                /// Text
                const Text(
                  'ParkSense',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}