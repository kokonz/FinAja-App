import 'package:flutter/material.dart';
import '../routes.dart';
import '../theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Safe area frame 390x844-style layout
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: AppColors.white)),
          // Wallet icon
          Positioned(
            left: 159, top: 250,
            child: SizedBox(
              width: 79, height: 55,
              child: Stack(
                children: [
                  // Body
                  Positioned(
                    left: 0, top: 12,
                    child: Container(
                      width: 72, height: 43.2,
                      decoration: BoxDecoration(
                        color: AppColors.emerald500,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  // Flap
                  Positioned(
                    left: 43.2, top: 0,
                    child: Container(
                      width: 36, height: 25.92,
                      decoration: BoxDecoration(
                        color: AppColors.emerald200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  // Button dot
                  Positioned(
                    left: 56.16, top: 20.16,
                    child: Container(
                      width: 10, height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.white, shape: BoxShape.circle),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // LogoText
          const Positioned(
            left: 145, top: 345,
            child: Text('FinAja',
              style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.black),
            ),
          ),
          // Loading dots + text
          Positioned(
            left: 170, top: 420,
            child: AnimatedBuilder(
              animation: _c,
              builder: (_, __) {
                final t = _c.value;
                return Row(
                  children: List.generate(3, (i) {
                    final active = (t * 3).floor() % 3 == i;
                    final color = active ? AppColors.emerald500 : AppColors.emerald200;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 8, height: 8,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                    );
                  }),
                );
              },
            ),
          ),
          const Positioned(
            left: 135, top: 455,
            child: Text('Loading...',
              style: TextStyle(fontSize: 14, color: AppColors.gray600),
            ),
          ),
        ],
      ),
    );
  }
}
