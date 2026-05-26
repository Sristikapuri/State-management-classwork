import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management_classwork/screens/menu_screen.dart';
import 'package:state_management_classwork/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: HimalayanBrewApp()));
}

class HimalayanBrewApp extends StatelessWidget {
  const HimalayanBrewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Himalayan Brew',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MenuScreen(),
    );
  }
}
