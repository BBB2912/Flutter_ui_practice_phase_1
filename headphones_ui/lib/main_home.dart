import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:headphones_ui/main_screen.dart';
import 'package:headphones_ui/menu_screen.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      angle: 0.0,
      mainScreenScale: 0.1,
      borderRadius: 40,
      showShadow: true,
      menuScreen: MenuScreen(), mainScreen: MainScreen());
  }
}
