import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<String> menuOptions = [
    'Home',
    'Notification',
    'Payments',
    'Near Me',
    'Help',
    'Settings',
  ];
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
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              menuAppBar(),
              const SizedBox(height: 30),
              profileDetails(),
               const SizedBox(height: 30),
              menuOptionsWidget(),
              
            ],
          ),
        ),
      ),
    );
  }

  Widget menuOptionsWidget() {
    return 
       Expanded(
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
           children: [
           ...menuOptions.map((menuOption){
              return ListTile(
                    title: Text(
                      menuOption,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
            }),
             
               const Divider(
                  thickness: 4,
                  color: Colors.white,
                  endIndent: 200,
                ),
                 GestureDetector(
                  onTap: () {
                    ZoomDrawer.of(context)!.close();
                  },
                   child: Text(
                                   'Exit',
                                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                                   ),
                                 ),
                 ),
           ],
         ),
       );
  }

  Widget profileDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 46,
          backgroundColor: Colors.white,
          backgroundImage: AssetImage('assets/donald_duck.jpg'),
        ),
        Text(
          'Donal Duck',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget menuAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            text: 'e'.toUpperCase(),
            style: TextStyle(
              color: Colors.amber,
              fontSize: 30,
              fontWeight: FontWeight.w500,
            ),
            children: [
              TextSpan(
                text: 'buy'.toUpperCase(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        Row(
          children: [
            GestureDetector(
              child: Icon(Icons.menu, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 10),
            Icon(Icons.search, color: Colors.white, size: 30),
            const SizedBox(width: 10),
            Icon(Icons.shopping_cart, color: Colors.white, size: 30),
          ],
        ),
      ],
    );
  }
}
