import 'package:animated_drawer/meal_page.dart';
import 'package:animated_drawer/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent[400],
      body: ZoomDrawer(angle:0.0,menuScreen: MenuScreen(), mainScreen: MealScreen()),
    );
  }
}
