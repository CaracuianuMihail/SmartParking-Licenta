import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:aplicatie_android/core/constants/colors.dart';
import 'package:aplicatie_android/app/router/routes.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final history = const [
      ('Parcare Ismail', '50MDL'),
      ('Parcare A.S.E.M.', '85MDL'),
      ('Parcare ZityMall', '67MDL'),
    ];

    return Scaffold(
      body: Stack(
        children: [
          // background gradient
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
                    'Achitare',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Achitare sesiune de parcare',
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 18),

                  // Card Detalii sesiune
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Center(
                          child: Text(
                            'Detalii sesiune:',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF3A1E1E),
                            ),
                          ),
                        ),
                        SizedBox(height: 14),

                        _DetailRow(icon: Icons.location_on, text: 'Locație: Parcare Ismail'),
                        SizedBox(height: 8),
                        _DetailRow(icon: Icons.timer, text: 'Timp de start: 10:30'),
                        SizedBox(height: 8),
                        _DetailRow(icon: Icons.hourglass_bottom, text: 'Durată: 1h 20m'),
                        SizedBox(height: 8),
                        _DetailRow(icon: Icons.attach_money, text: 'Preț / oră: 15 MDL'),

                        SizedBox(height: 14),
                        Text(
                          'Total spre achitare: 20 MDL',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Achitare acum
                  Center(
                    child: SizedBox(
                      width: 220,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: integrare plată (Stripe / PayNet / etc)
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Plata (demo)')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6FA7F2),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Achitare acum',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Istoric Achitare
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCE9FF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Istoric Achitare',
                                  style: TextStyle(fontWeight: FontWeight.w900),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Vezi tot (demo)')),
                                  );
                                },
                                child: const Text(
                                  'vezi tot',
                                  style: TextStyle(decoration: TextDecoration.underline),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        ...history.map((e) => _HistoryRow(name: e.$1, price: e.$2)),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Bottom nav
                  _BottomNav(
                    active: _Tab.pay,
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

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final String name;
  final String price;

  const _HistoryRow({required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x66FFFFFF))),
      ),
      child: Row(
        children: [
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w600))),
          const Text('—', style: TextStyle(color: Colors.black54)),
          const SizedBox(width: 18),
          Text(price, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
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