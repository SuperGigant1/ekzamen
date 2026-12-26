import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DayHeader extends StatelessWidget {
  final String date;
  final String summary;

  const DayHeader({
    super.key,
    required this.date,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          date,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Text(
          summary,
          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}