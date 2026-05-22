// ignore_for_file: unused_local_variable, avoid_unnecessary_containers, sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:flutter_application_77/core/app_colors.dart';
import 'package:flutter_application_77/core/app_strings.dart';
import 'package:flutter_application_77/presentation/widget/gradient_scaffold.dart';
import 'package:flutter_application_77/presentation/widget/number_tile.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_77/presentation/provider/lottery_provider.dart';
import 'package:flutter_application_77/presentation/screen/result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _selectedNumber;

  @override
  Widget build(BuildContext context) {
    final lotteryProvider = Provider.of<LotteryProvider>(context);

    return GradientScaffold(
      title: AppStrings.homeTitle,
      body: Container(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 115),

              Icon(Icons.casino, size: 100, color: AppColors.accentCyan),

              const SizedBox(height: 10),

              SizedBox(
                width: 250,
                child: Text(
                  AppStrings.entryHeading,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                AppStrings.entrySubheading,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.whiteOpacity80,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: AppColors.glassGradient,
                  ),
                  border: Border.all(
                    color: AppColors.whiteOpacity30,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.blackOpacity10,
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final number = index + 1;
                    return NumberTile(
                      number: number,
                      isSelected: _selectedNumber == number,
                      onTap: () {
                        setState(() {
                          _selectedNumber = number;
                          lotteryProvider.setSelectedNumber(number);
                        });
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 45),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentCyan,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (_selectedNumber != null) {
                      final provider = Provider.of<LotteryProvider>(
                        context,
                        listen: false,
                      );

                      // FIXED: Calling playLottery() here matches your provider implementation perfectly!
                      provider.playLottery();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ResultScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please select a number before clicking play!',
                          ),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'Play Lottery',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
