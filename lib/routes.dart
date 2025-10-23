import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/overview_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/split_bill_screen.dart';
import 'screens/settings_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const overview = '/overview';
  static const transactions = '/transactions';
  static const splitBill = '/split-bill';
  static const settings = '/settings';

  static Map<String, WidgetBuilder> map = {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    // pakai kelas yg ADA di overview_screen.dart (OverviewPage)
    overview: (_) => const OverviewPage(),
    transactions: (_) => const TransactionsScreen(),
    splitBill: (_) => const SplitBillScreen(),
    settings: (_) => const SettingsScreen(),
  };
}
