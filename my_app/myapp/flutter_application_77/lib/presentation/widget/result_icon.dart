import 'package:flutter/material.dart';
import 'package:flutter_application_77/core/app_colors.dart';

class ResultIcon extends StatelessWidget {
  const ResultIcon({super.key, required this.isWinner});

  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.whiteOpacity20,
      ),
      child: Text(isWinner ? '🎉' : '😭', style: const TextStyle(fontSize: 60)),
    );
  }
}
