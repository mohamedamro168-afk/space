import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'ui/screens/login_screen.dart';

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space-app',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.black,
      ),
      home: const LoginScreen(),
    );
  }
}
