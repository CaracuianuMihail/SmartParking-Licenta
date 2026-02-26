import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:aplicatie_android/app/router/routes.dart';
import 'package:aplicatie_android/core/constants/colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo data (mai târziu vine din backend / token)
    const name = 'Caracuianu Mihail';
    const email = 'caracuianu.mihail@gmail.com';

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.top, AppColors.bottom],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text(
                    'Profil',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Setările contului personal',
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 18),

                  // Card user
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 16,
                          color: Color(0x22000000),
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF6FA7F2), width: 2),
                          ),
                          child: const Icon(Icons.person_outline, size: 30, color: Color(0xFF6FA7F2)),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                              SizedBox(height: 4),
                              Text(email, style: TextStyle(color: Colors.black54)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  _menuButton(
                    title: 'Informații cont personal',
                    onTap: () => context.go(Routes.profileInfo),
                  ),
                  const SizedBox(height: 12),
                  _menuButton(
                    title: 'Achitare',
                    onTap: () => context.go(Routes.profilePaymentSettings),
                  ),
                  const SizedBox(height: 12),
                  _menuButton(
                    title: 'Setări',
                    onTap: () => context.go(Routes.profileSettings),
                  ),

                  const SizedBox(height: 22),

                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () async {
                          // TODO: ștergem token + logout real
                          // ex: GetIt.I<TokenStorage>().clear();
                          context.go(Routes.login);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2F66E6),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Deconectare',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  _BottomNav(
                    active: _Tab.profile,
                    onTap: (tab) {
                      switch (tab) {
                        case _Tab.dashboard:
                          context.go(Routes.dashboard);
                          break;
                        case _Tab.map:
                          context.go(Routes.map);
                          break;
                        case _Tab.pay:
                          context.go(Routes.pay);
                          break;
                        case _Tab.profile:
                          context.go(Routes.profile);
                          break;
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuButton({required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              blurRadius: 14,
              color: Color(0x18000000),
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }
}

enum _Tab { dashboard, map, pay, profile }

class _BottomNav extends StatelessWidget {
  final _Tab active;
  final void Function(_Tab tab) onTap;

  const _BottomNav({required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.dashboard_outlined,
            label: 'Tablou de bord',
            active: active == _Tab.dashboard,
            onTap: () => onTap(_Tab.dashboard),
          ),
          _NavItem(
            icon: Icons.map_outlined,
            label: 'Hartă',
            active: active == _Tab.map,
            onTap: () => onTap(_Tab.map),
          ),
          _NavItem(
            icon: Icons.payments_outlined,
            label: 'Achitare',
            active: active == _Tab.pay,
            onTap: () => onTap(_Tab.pay),
          ),
          _NavItem(
            icon: Icons.person_outline,
            label: 'Profil',
            active: active == _Tab.profile,
            onTap: () => onTap(_Tab.profile),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? Colors.blue : Colors.black54;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: color)),
          ],
        ),
      ),
    );
  }
}