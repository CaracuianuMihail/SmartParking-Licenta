import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:aplicatie_android/core/constants/colors.dart';
import 'package:aplicatie_android/app/router/routes.dart';

class ProfilePaymentSettingsPage extends StatefulWidget {
  const ProfilePaymentSettingsPage({super.key});

  @override
  State<ProfilePaymentSettingsPage> createState() => _ProfilePaymentSettingsPageState();
}

class _ProfilePaymentSettingsPageState extends State<ProfilePaymentSettingsPage> {
  final _nameCtrl = TextEditingController();
  final _cardCtrl = TextEditingController();
  final _mmCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();

  bool _agree = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _cardCtrl.dispose();
    _mmCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_agree) return;

    // TODO: salvare reală (backend / storage securizat)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Card salvat (demo)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Demo user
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
                              Text(name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                              SizedBox(height: 4),
                              Text(email, style: TextStyle(color: Colors.black54)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Card Achitare
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Achitare', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 14),

                        _input(
                          controller: _nameCtrl,
                          hint: 'Nume deținător card',
                        ),
                        const SizedBox(height: 12),

                        _input(
                          controller: _cardCtrl,
                          hint: 'Număr card',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _input(
                                controller: _mmCtrl,
                                hint: 'mm/yyyy',
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _input(
                                controller: _cvvCtrl,
                                hint: 'CVV',
                                keyboardType: TextInputType.number,
                                obscureText: true,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: _agree,
                              onChanged: (v) => setState(() => _agree = v ?? false),
                            ),
                            const Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: Text(
                                  'Am citit și accept termenii de utilizare, regulile de zbor și politica de confidențialitate',
                                  style: TextStyle(fontSize: 12.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  Center(
                    child: SizedBox(
                      width: 240,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: _agree ? _save : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2F66E6),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: const Color(0xFF2F66E6).withOpacity(0.35),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text(
                          'Salvați informațiile\ndespre card',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => context.go(Routes.profile),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F66E6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Înapoi la profil', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF2F4F8),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}