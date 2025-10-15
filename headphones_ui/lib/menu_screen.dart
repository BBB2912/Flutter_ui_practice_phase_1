import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> menuOptions = [
    {'icon': Icons.home_outlined, 'text': 'Home'},
    {'icon': Icons.person_4_outlined, 'text': 'Account'},
    {'icon': Icons.wallet, 'text': 'Wallet'},
    {'icon': Icons.notifications_none, 'text': 'Notifications'},
    {'icon': Icons.dark_mode_outlined, 'text': 'Night Mode'},
    {'icon': Icons.logout, 'text': 'Logout'},
  ];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                ZoomDrawer.of(context)!.close();
              },
              child: Icon(Icons.arrow_back, color: Colors.white, size: 40),
            ),
            Container(
              height: 70,
              width: 70,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'H',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
        
            Container(
              height: MediaQuery.of(context).size.height*0.6,
              child: ListView.builder(
                itemCount: menuOptions.length,
                itemBuilder: (context, index) {
                  final menuOption = menuOptions[index];
                  return ListTile(
                    leading: Icon(menuOption['icon'], color: Colors.white),
                    title: Text(
                      menuOption['text'],
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
