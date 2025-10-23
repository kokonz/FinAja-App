import 'package:flutter/material.dart';
import '../routes.dart';
import '../theme.dart';

class AppNavBar extends StatelessWidget {
  /// route name sekarang (AppRoutes.overview / transactions / splitBill / settings)
  final String current;

  const AppNavBar({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    final items = <_NavItem>[
      _NavItem(Icons.dashboard_rounded, 'Overview', AppRoutes.overview),
      _NavItem(Icons.receipt_long_rounded, 'Transactions', AppRoutes.transactions),
      _NavItem(Icons.group_rounded, 'Split', AppRoutes.splitBill),
      _NavItem(Icons.settings_rounded, 'Settings', AppRoutes.settings),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: items.map((e) {
          final isActive = e.route == current;
          return Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                if (!isActive) {
                  Navigator.pushReplacementNamed(context, e.route);
                }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(e.icon, size: 22,
                      color: isActive ? AppColors.emerald500 : AppColors.gray600),
                  const SizedBox(height: 2),
                  Text(
                    e.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isActive ? AppColors.emerald500 : AppColors.gray600,
                    ),
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String route;
  _NavItem(this.icon, this.label, this.route);
}
