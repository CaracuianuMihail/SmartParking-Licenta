import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:aplicatie_android/core/theme/theme_controller.dart';
import 'package:aplicatie_android/app/theme/app_theme.dart';
import 'router/app_router.dart';

class ParkSenseApp extends StatelessWidget {
  const ParkSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = GetIt.I<ThemeController>();

    return AnimatedBuilder(
      animation: theme,
      builder: (_, __) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark, // trebuie să existe (vezi pasul 5)
          themeMode: theme.themeMode,
          routerConfig: appRouter,
        );
      },
    );
  }
}