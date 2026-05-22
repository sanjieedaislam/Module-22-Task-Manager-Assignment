import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_77/core/app_strings.dart';
import 'package:flutter_application_77/presentation/provider/lottery_provider.dart';
import 'package:flutter_application_77/presentation/widget/gradient_scaffold.dart';
import 'package:flutter_application_77/presentation/widget/result_icon.dart';
import 'package:flutter_application_77/presentation/widget/result_number_card.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    final lotteryProvider = Provider.of<LotteryProvider>(context);
    final lotteryResult = lotteryProvider.getLotteryResult;

    final bool isWinner = lotteryResult?.isWinner ?? false;

    return GradientScaffold(
      showBackButton: true,
      title: AppStrings.resultTitle,
      gradientColors: isWinner
          ? <Color>[const Color(0xFF00E5FF), const Color(0xFF00838F)]
          : null,
      body: SafeArea(
        child: lotteryResult == null
            ? const Center(
                child: Text(
                  'No result yet. Please play first!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 80),

                    ResultIcon(isWinner: lotteryResult.isWinner),

                    const SizedBox(height: 35),

                    ResultNumberCard(result: lotteryResult),
                  ],
                ),
              ),
      ),
    );
  }
}
