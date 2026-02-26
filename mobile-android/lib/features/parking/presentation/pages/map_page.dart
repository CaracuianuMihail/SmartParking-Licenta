import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:aplicatie_android/core/constants/colors.dart';
import 'package:aplicatie_android/app/router/routes.dart';

class MapPage extends StatelessWidget {
  final String? mode; // nearest / current / null
  const MapPage({super.key, this.mode});

  @override
  Widget build(BuildContext context) {
    final bannerText = switch (mode) {
      'nearest' => 'Căutăm cel mai apropiat loc liber...',
      'current' => 'Afișăm parcarea curentă pe hartă...',
      _ => null,
    };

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
                    'Harta',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  const Text('Găsiți locuri de parcare în apropiere', style: TextStyle(color: Colors.white70)),

                  if (bannerText != null) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white.withOpacity(0.22)),
                      ),
                      child: Text(bannerText, style: const TextStyle(color: Colors.white)),
                    ),
                  ],

                  const SizedBox(height: 18),
                  const Center(
                    child: Text(
                      'Cauți un loc de\nparcare?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        height: 1.05,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  _SearchField(
                    hint: 'Locația curentă',
                    onTap: () {},
                    trailing: null,
                  ),

                  const SizedBox(height: 12),

                  _SearchField(
                    hint: 'Parcare Ismail',
                    onTap: () {},
                    trailing: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search, color: Colors.white),
                    ),
                    showDivider: true,
                  ),

                  const SizedBox(height: 14),

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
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
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            Container(
                              color: const Color(0xFFF2F2F2),
                              child: const Center(
                                child: Icon(Icons.map_outlined, size: 64, color: Colors.black26),
                              ),
                            ),
                            Positioned(
                              left: 16,
                              bottom: 16,
                              child: SizedBox(
                                width: 140,
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6FA7F2),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                  child: const Text('Vezi detalii'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  _BottomNav(
                    active: _Tab.map,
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
}

class _SearchField extends StatelessWidget {
  final String hint;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showDivider;

  const _SearchField({
    required this.hint,
    required this.onTap,
    required this.trailing,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.22)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Expanded(
              child: Text(hint, style: const TextStyle(color: Colors.white, fontSize: 15)),
            ),
            if (showDivider)
              Container(width: 1, height: 28, color: Colors.white.withOpacity(0.30)),
            if (trailing != null) trailing!,
            const SizedBox(width: 6),
          ],
        ),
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