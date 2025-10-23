import 'package:flutter/material.dart';
import '../routes.dart';
import '../theme.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: Container(color: AppColors.white)),
            const Positioned(
              left: 28, top: 96,
              child: Text(
                'Welcome Back 👋',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.black),
              ),
            ),
            const Positioned(
              left: 28, top: 130,
              child: Text(
                'Login to your FinAja account',
                style: TextStyle(fontSize: 14, color: AppColors.gray600),
              ),
            ),
            // Email field
            Positioned(
              left: 24, top: 190, right: 24,
              child: TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(
                  labelText: 'Email address',
                ),
              ),
            ),
            // Password field
            Positioned(
              left: 24, top: 260, right: 24,
              child: TextField(
                controller: passCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                ),
              ),
            ),
            const Positioned(
              right: 24, top: 325,
              child: Text('Forgot password?',
                  style: TextStyle(fontSize: 12, color: AppColors.emerald500, fontWeight: FontWeight.w500)),
            ),
            // Login button
            Positioned(
              left: 24, right: 24, top: 360,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.overview),
                child: const Text('Login'),
              ),
            ),
            // divider "or"
            Positioned(
              left: 24, right: 24, top: 440,
              child: Row(
                children: [
                  const Expanded(child: Divider(color: AppColors.gray200, thickness: 1)),
                  const SizedBox(width: 10),
                  const Text('or', style: TextStyle(fontSize: 12, color: AppColors.gray600)),
                  const SizedBox(width: 10),
                  const Expanded(child: Divider(color: AppColors.gray200, thickness: 1)),
                ],
              ),
            ),
            // Google button
            Positioned(
              left: 24, right: 24, top: 465,
              child: OutlinedButton(
                onPressed: () {},
                child: const Text('Continue with Google'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
