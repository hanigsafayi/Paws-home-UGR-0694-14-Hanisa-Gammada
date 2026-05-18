import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/pet_provider.dart';
import 'screens/home_screen.dart';
import 'core/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PetProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pet Adoption Manager',
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}