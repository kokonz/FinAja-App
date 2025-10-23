import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_navbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool faceId = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned(
              left: 24, top: 24,
              child: Text('Settings',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            const Positioned(
              left: 24, top: 70,
              child: Text('Personal Information',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            Positioned(left: 24, right: 24, top: 94, child: _rowBox(const Text('Name: Koko'))),
            Positioned(left: 24, right: 24, top: 156, child: _rowBox(const Text('Email: koko@example.com'))),

            const Positioned(
              left: 24, top: 226,
              child: Text('Card Details',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            Positioned(left: 24, right: 24, top: 250, child: _rowBox(const Text('VISA •• 4821'))),

            const Positioned(
              left: 24, top: 320,
              child: Text('Security',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            Positioned(
              left: 24, right: 24, top: 344,
              child: _rowBox(const Text('Change Password')),
            ),
            Positioned(
              left: 24, right: 24, top: 406,
              child: _rowBox(
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Face ID', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    _Toggle(
                      valueBuilder: (context) => (context as Element).findAncestorStateOfType<_SettingsScreenState>()!.faceId,
                      onChanged: (context, v) {
                        final st = (context as Element).findAncestorStateOfType<_SettingsScreenState>()!;
                        st.setState(() => st.faceId = v);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24, right: 24, top: 490,
              child: _rowBox(const Text('Logout', style: TextStyle(color: AppColors.red500, fontWeight: FontWeight.w600))),
            ),
            const Positioned(
              left: 0, right: 0, bottom: 0,
              child: AppNavBar(current: '/settings'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowBox(Widget child) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}

class _Toggle extends StatelessWidget {
  final bool Function(BuildContext) valueBuilder;
  final void Function(BuildContext, bool) onChanged;

  const _Toggle({required this.valueBuilder, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final value = valueBuilder(context);
    return GestureDetector(
      onTap: () => onChanged(context, !value),
      child: Container(
        width: 50, height: 32,
        decoration: BoxDecoration(
          color: AppColors.emerald200,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gray200),
        ),
        child: AnimatedAlign(
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          duration: const Duration(milliseconds: 200),
          child: Container(
            margin: const EdgeInsets.all(4),
            width: 24, height: 24,
            decoration: const BoxDecoration(
              color: AppColors.emerald500, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
