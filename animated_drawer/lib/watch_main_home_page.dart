import 'package:animated_drawer/main_home_page.dart';
import 'package:animated_drawer/menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class WatchMainHomePage extends StatelessWidget {
  const WatchMainHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: ZoomDrawer(
          menuScreenWidth: MediaQuery.of(context).size.width,
          mainScreen: MainHomePage(), 
          menuScreen: MenuPage(),
          borderRadius: 40,
          showShadow: true,
          slideWidth: 250,
          angle: -8.0,
          slideHeight: 50,

          ),
      ),
    );
  }
}
