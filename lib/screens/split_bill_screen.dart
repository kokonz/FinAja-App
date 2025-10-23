import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_navbar.dart';

class SplitBillScreen extends StatelessWidget {
  const SplitBillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final members = [
      _Member('Koko', 'Rp 20k'),
      _Member('Dimas', 'Rp 20k'),
      _Member('Fadya', 'Rp 20k'),
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned(
              left: 24, top: 24,
              child: Text('Split Bill',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            // Scan card
            Positioned(
              left: 24, right: 24, top: 64, height: 180,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.gray200),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 16, top: 18,
                      child: Text('Scan Receipt',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
                    ),
                    Positioned(
                      left: 16, right: 16, top: 44, bottom: 16,
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.gray50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.gray200),
                          ),
                          child: const Center(
                            child: Text('Tap to upload / scan',
                                style: TextStyle(fontSize: 12, color: AppColors.gray600)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 24, top: 260,
              child: Text('Members',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            Positioned.fill(
              top: 288, left: 24, right: 24, bottom: 140,
              child: ListView.separated(
                itemCount: members.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _memberTile(members[i]),
              ),
            ),
            Positioned(
              left: 24, right: 24, top: 468,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Split Now'),
              ),
            ),
            const Positioned(
              left: 0, right: 0, bottom: 0,
              child: AppNavBar(current: '/split-bill'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _memberTile(_Member m) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 16, top: 14,
            child: Text(m.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
          ),
          Positioned(
            right: 16, top: 6, bottom: 6, width: 80,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.gray50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.gray200),
              ),
              child: Center(
                child: Text(m.share,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Member {
  final String name;
  final String share;
  _Member(this.name, this.share);
}
