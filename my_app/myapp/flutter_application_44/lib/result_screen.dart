// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/provider/lottery_provider.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LotteryProvider>(context);

    const Color customRoyalBlue = Color(0xFF0D5EF4);
    const Color customDarkNavy = Color(0xFF04193F);
    const List<Color> ballBlueGradient = [
      Color(0xFF4A90E2),
      Color(0xFF1062FE),
      Color(0xFF0030A1),
    ];
    const List<Color> ballYellowGradient = [
      Color(0xFFFFF199),
      Color(0xFFEAA000),
      Color(0xFFB57000),
    ];
    const List<Color> ballWhiteGradient = [
      Color(0xFFFFFFFF),
      Color(0xFFECEFF4),
      Color(0xFFCFD8E5),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: customRoyalBlue,
            size: 22,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Latest Results",
          style: TextStyle(
            color: customDarkNavy,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            const Text(
              "Winning Numbers",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: customDarkNavy,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: provider.winningNumbers.map((n) {
                int index = provider.winningNumbers.indexOf(n);

                List<Color> currentGradient = ballBlueGradient;
                if (index == 2) {
                  currentGradient = ballYellowGradient;
                }

                return _build3DBall(
                  number: n,
                  gradientColors: currentGradient,
                  textColor: Colors.white,
                );
              }).toList(),
            ),

            const SizedBox(height: 18),
            const Text(
              "April 15, 2024",
              style: TextStyle(
                color: Color(0xFF8E9BB2),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const Spacer(flex: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Divider(
                color: Colors.grey.withOpacity(0.15),
                thickness: 1.2,
              ),
            ),
            const Spacer(flex: 1),

            const Text(
              "Your Numbers",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: customDarkNavy,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: provider.selectedNumbers.map((n) {
                List<Color> selectedGradient;
                Color selectedTextColor;
                int index = provider.selectedNumbers.indexOf(n);

                if (index == 1) {
                  selectedGradient = ballBlueGradient;
                  selectedTextColor = Colors.white;
                } else if (index == 3) {
                  selectedGradient = ballYellowGradient;
                  selectedTextColor = Colors.white;
                } else {
                  selectedGradient = ballWhiteGradient;
                  selectedTextColor = customDarkNavy;
                }

                return _build3DBall(
                  number: n,
                  gradientColors: selectedGradient,
                  textColor: selectedTextColor,
                );
              }).toList(),
            ),

            const Spacer(flex: 3),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4CAF50).withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF4CAF50),
                size: 60,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Congratulations! You Win!",
              style: TextStyle(
                color: Color(0xFF2E7D32),
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.2,
              ),
            ),

            const Spacer(flex: 3),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  provider.reset();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: customRoyalBlue,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shadowColor: customRoyalBlue.withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Play Again",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _build3DBall({
    required int number,
    required List<Color> gradientColors,
    required Color textColor,
  }) {
    String formattedNum = number < 10 ? "0$number" : "$number";

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.6, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            formattedNum,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              shadows: [
                Shadow(
                  color: textColor == Colors.white
                      ? Colors.black.withOpacity(0.2)
                      : Colors.white.withOpacity(0.6),
                  offset: const Offset(0, 1),
                  blurRadius: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
