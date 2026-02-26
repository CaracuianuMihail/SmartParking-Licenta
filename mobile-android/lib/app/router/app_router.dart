import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/parking/presentation/pages/map_page.dart';
import '../../features/parking/presentation/pages/dashboard_page.dart';
import '../../features/payment/presentation/pages/payment_page.dart';
import '../../features/profile/presentation/pages/profile_info_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/profile/presentation/pages/profile_payment_set_page.dart';
import '../../features/profile/presentation/pages/profile_settings_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import 'routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(
      path: Routes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: Routes.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: Routes.register,
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: Routes.dashboard,
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: Routes.map,
      builder: (context, state) => const MapPage(),
    ),
    GoRoute(
      path: Routes.pay,
      builder: (context, state) => const PaymentPage(),
    ),
    GoRoute(
      path: Routes.profile,
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: Routes.profileInfo,
      builder: (context, state) => const ProfileInfoPage(),
    ),
    GoRoute(
      path: Routes.profilePaymentSettings,
      builder: (context, state) => const ProfilePaymentSettingsPage(),
    ),
    GoRoute(
      path: Routes.profileSettings,
      builder: (context, state) => const ProfileSettingsPage(),
    ),
  ],
);