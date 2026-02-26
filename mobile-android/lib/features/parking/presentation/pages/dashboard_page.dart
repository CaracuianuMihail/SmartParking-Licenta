import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'package:aplicatie_android/core/constants/colors.dart';
import 'package:aplicatie_android/features/parking/domain/usecases/get_parking_status_usecase.dart';
import 'package:aplicatie_android/features/parking/data/dto/parking_status_dto.dart';
import 'package:aplicatie_android/app/router/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:aplicatie_android/app/router/routes.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  ParkingStatusDto? _data;
  String _error = '';
  bool _loading = true;

  Timer? _timer;
  int _secondsAgo = 0;

  final int _total = 70;

  @override
  void initState() {
    super.initState();
    _fetch();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => _fetch());
    Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _secondsAgo++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _fetch() async {
    try {
      final usecase = GetIt.instance<GetParkingStatusUseCase>();
      final res = await usecase();

      if (!mounted) return;
      setState(() {
        _data = res;
        _error = '';
        _loading = false;
        _secondsAgo = 0;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final occupied = (_data?.occupied ?? false) ? 1 : 0;
    final free = _total - occupied;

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
                children: [
                  _header(),
                  const SizedBox(height: 14),

                  if (_loading) const LinearProgressIndicator(),
                  if (_error.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(_error, style: const TextStyle(color: Colors.white)),
                    ),

                  const SizedBox(height: 10),
                  _availabilityCard(free: free, occupied: occupied, total: _total),
                  const SizedBox(height: 14),
                  _currentParkingCard(),
                  const Spacer(),
                  _bottomNav(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tablou de bord',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white),
              ),
              SizedBox(height: 4),
              Text('Prezentare generală a parcării în timp real', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        IconButton(
          onPressed: _fetch,
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        )
      ],
    );
  }

  Widget _availabilityCard({required int free, required int occupied, required int total}) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Disponibilitate parcare', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          _dotRow(color: Colors.green, text: 'Disponibil: $free'),
          const SizedBox(height: 6),
          _dotRow(color: Colors.red, text: 'Ocupat: $occupied'),
          const SizedBox(height: 6),
          _dotRow(color: Colors.blue, text: 'Total: $total'),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.black54),
              const SizedBox(width: 6),
              Text('Ultima actualizare: $_secondsAgo secunde'),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.go(Routes.map);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6FA7F2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Găsește cel mai\naproape loc liber', textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }

  Widget _currentParkingCard() {
    final occupiedText = (_data?.occupied ?? false) ? 'Occupied' : 'Free spots available';
    final dist = _data?.distanceCm?.toStringAsFixed(0) ?? '-';

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.local_parking, color: Colors.blue),
              SizedBox(width: 8),
              Text('Parcare Curentă', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Nume: UTM - Parcare A'),
          const SizedBox(height: 6),
          Row(
            children: [
              const Text('Status: '),
              Icon(Icons.circle, size: 10, color: (_data?.occupied ?? false) ? Colors.red : Colors.green),
              const SizedBox(width: 6),
              Text(occupiedText),
            ],
          ),
          const SizedBox(height: 6),
          Text('Distanță: ${dist} cm'),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.go(Routes.map);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6FA7F2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Vizualizare pe\nhartă', textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Column(
              children: [
                Text('Azi', style: TextStyle(fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Nume: UTM - Parcare A'),
                Text('Ore de vârf: 14:00 - 16:00'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(blurRadius: 16, color: Color(0x22000000), offset: Offset(0, 10)),
        ],
      ),
      child: child,
    );
  }

  Widget _dotRow({required Color color, required String text}) {
    return Row(
      children: [
        Icon(Icons.circle, size: 10, color: color),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  // ✅ Bottom nav cu navigare
  Widget _bottomNav() {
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
            icon: Icons.dashboard,
            label: 'Tablou de bord',
            active: true,
            onTap: () => context.go(Routes.dashboard),
          ),
          _NavItem(
            icon: Icons.map_outlined,
            label: 'Hartă',
            active: false,
            onTap: () => context.go(Routes.map),
          ),
          _NavItem(
            icon: Icons.payments_outlined,
            label: 'Achitare',
            active: false,
            onTap: () => context.go(Routes.pay),
          ),
          _NavItem(
            icon: Icons.person_outline,
            label: 'Profil',
            active: false,
            onTap: () => context.go(Routes.profile),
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