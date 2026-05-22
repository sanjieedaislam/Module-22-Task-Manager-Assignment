import 'package:flutter/material.dart';
import 'package:flutter_application_77/core/app_colors.dart';
import 'package:flutter_application_77/core/app_strings.dart';
import 'package:flutter_application_77/domain/entities/lottery_result.dart';

class ResultNumberCard extends StatelessWidget {
  const ResultNumberCard({super.key, required this.result});

  final LotteryResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColors.whiteOpacity15,
        border: Border.all(color: AppColors.whiteOpacity30),
      ),
      child: Column(
        children: [
          _buildNumberCircle(
            AppStrings.yourNumber,
            result.userNumber,
            AppColors.blueAccent,
            Icons.person,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Divider(color: AppColors.whiteOpacity50, thickness: 1),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "VS",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Divider(color: AppColors.whiteOpacity50, thickness: 1),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildNumberCircle(
            AppStrings.winningNumber,
            result.winningNumber,
            AppColors.accentCyan,
            Icons.casino,
          ),
        ],
      ),
    );
  }

  // স্ক্রিনশটে থাকা কাস্টম সার্কেল মেথড
  Widget _buildNumberCircle(
    String label,
    int number,
    Color color,
    IconData icon,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white70, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          width: 60,
          height: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
