import 'package:animated_drawer/models/menu_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class MenuOptions {
  static const home = MenuOption(Icons.home, "Home");
  static const cart = MenuOption(Icons.shopping_cart, "My Cart");
  static const order = MenuOption(Icons.today, "Order History");
  static const promo = MenuOption(Icons.description, "Enter Promo Code");
  static const wallet = MenuOption(Icons.account_balance_wallet, "Wallet");
  static const favorite = MenuOption(Icons.star, "Favorites");
  static const faq = MenuOption(Icons.help, "FAQs");
  static const support = MenuOption(Icons.phone, "Help");
  static const setting = MenuOption(Icons.settings, "Setting");
  static const logout = MenuOption(Icons.logout, "Logout");

  static const allOptions = [
    home,
    cart,
    order,
    promo,
    wallet,
    favorite,
    faq,
    support,
    setting,
    logout,
  ];
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent[400],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              onTap: () {
                ZoomDrawer.of(context)!.close();
              },
              child: Icon(Icons.close, color: Colors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(radius: 40, backgroundColor: Colors.white),
                const SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Hello,", style: TextStyle(fontSize: 18)),
                    Text(
                      "Justine",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ...MenuOptions.allOptions.map(optionsList)
        ],
      ),
    );
  }
}

Widget optionsList(MenuOption item) {
    return ListTile(
      leading: Icon(
        item.icon,
        color: Colors.black,
      ),
      title: Text(item.label),
      minLeadingWidth: 10,
    );
  }
