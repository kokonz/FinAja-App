import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_navbar.dart';
import '../widgets/money_text.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _Tx('Salary (Part-time)', '12 Oct 2025', '+ Rp 1.200.000', true),
      _Tx('Coffee Shop', '12 Oct 2025', '- Rp 28.000', false),
      _Tx('Ride-hailing', '11 Oct 2025', '- Rp 18.000', false),
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned(
              left: 24, top: 24,
              child: Text('Transactions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.black)),
            ),
            Positioned(
              left: 24, right: 24, top: 64,
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search transaction...',
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
            Positioned(
              left: 24, right: 24, top: 116, height: 32,
              child: Row(
                children: [
                  _chip('All', true),
                  const SizedBox(width: 8),
                  _chip('Income', false),
                  const SizedBox(width: 8),
                  _chip('Expense', false),
                ],
              ),
            ),
            Positioned.fill(
              top: 164, left: 24, right: 24, bottom: 80,
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _txTile(items[i]),
              ),
            ),
            const Positioned(
              left: 0, right: 0, bottom: 0,
              child: AppNavBar(current: '/transactions'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: active ? AppColors.emerald500 : AppColors.gray600,
        ),
      ),
    );
  }

  Widget _txTile(_Tx tx) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 16, top: 12,
            child: Text(tx.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
          ),
          Positioned(
            left: 16, top: 34,
            child: Text(tx.date, style: const TextStyle(fontSize: 12, color: AppColors.gray600)),
          ),
          Positioned(
            right: 16, top: 20,
            child: MoneyText(tx.amount, positive: tx.positive),
          ),
        ],
      ),
    );
  }
}

class _Tx {
  final String title;
  final String date;
  final String amount;
  final bool positive;
  _Tx(this.title, this.date, this.amount, this.positive);
}
