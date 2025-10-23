import 'package:flutter/material.dart';
import '../theme.dart';

class MoneyText extends StatelessWidget {
  final String text;
  final bool positive;
  final TextAlign align;
  final FontWeight fontWeight;
  final double fontSize;

  const MoneyText(
    this.text, {
    super.key,
    this.positive = true,
    this.align = TextAlign.right,
    this.fontWeight = FontWeight.w600,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        color: positive ? AppColors.emerald500 : AppColors.red500,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
