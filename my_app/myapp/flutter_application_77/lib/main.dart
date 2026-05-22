import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_77/presentation/provider/lottery_provider.dart';
import 'package:flutter_application_77/presentation/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LotteryProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mini Lottery',
        theme: ThemeData(useMaterial3: true),
        home: const HomeScreen(),
      ),
    );
  }
}
