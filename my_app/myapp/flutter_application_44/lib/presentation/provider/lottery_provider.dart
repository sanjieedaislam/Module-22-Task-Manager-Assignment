import 'dart:math';
import 'package:flutter/material.dart';

class LotteryProvider extends ChangeNotifier {
  double walletBalance = 125.00;
  List<int> selectedNumbers = [];
  List<int> winningNumbers = [];
  bool hasResult = false;

  void toggleNumber(int number) {
    if (selectedNumbers.contains(number)) {
      selectedNumbers.remove(number);
    } else if (selectedNumbers.length < 5) {
      selectedNumbers.add(number);
    }
    notifyListeners();
  }

  void generateResult() {
    if (selectedNumbers.length == 5) {
      winningNumbers = [];
      var random = Random();
      while (winningNumbers.length < 5) {
        int num = random.nextInt(50) + 1;
        if (!winningNumbers.contains(num)) winningNumbers.add(num);
      }
      winningNumbers.sort();
      hasResult = true;
      notifyListeners();
    }
  }

  void reset() {
    selectedNumbers = [];
    winningNumbers = [];
    hasResult = false;
    notifyListeners();
  }
}
