// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_77/core/app_colors.dart';

class NumberTile extends StatelessWidget {
  const NumberTile({
    super.key,
    required this.number,
    required this.isSelected,
    required this.onTap,
  });

  final int number;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          // Gradient logic added from your screenshot
          gradient: isSelected
              ? LinearGradient(colors: AppColors.accentGradient)
              : LinearGradient(colors: AppColors.tileGradient),
          // Border logic added from your screenshot
          border: Border.all(
            color: isSelected
                ? AppColors.accentCyanLight
                : AppColors.whiteOpacity30,
          ),
          // BoxShadow logic added from your screenshot
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.blackOpacity10,
                    blurRadius: 15,
                    spreadRadius: 5,
                  ),
                ]
              : null,
        ),
        child: Text(
          '$number',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
