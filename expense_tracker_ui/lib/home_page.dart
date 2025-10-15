import 'package:expense_tracker_ui/history.dart';
import 'package:expense_tracker_ui/my_cards.dart';
import 'package:flutter/material.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentTabIndex=0;
  final tabsMap={
    0:HistoryPage(),
    1:MyCards()
  };
  void _updateTabIndex(int index){
    setState(() {
      currentTabIndex=index;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: tabsMap[currentTabIndex],
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        backgroundColor: Colors.transparent,
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        currentIndex: currentTabIndex,
        items: [
          bottomNavigationbarItem(context, Icons.bar_chart_outlined,0,_updateTabIndex),
          bottomNavigationbarItem(context, Icons.add_card,1,_updateTabIndex),
          bottomNavigationbarItem(context, Icons.notifications,3,_updateTabIndex),
          bottomNavigationbarItem(context, Icons.settings,4,_updateTabIndex),
        ],
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

BottomNavigationBarItem bottomNavigationbarItem(
  BuildContext context,
  IconData icon,
  int index,
  updateTabIndex 
) {
  return BottomNavigationBarItem(
    icon: IconButton(
      onPressed:(){updateTabIndex(index);},
      icon: Icon(icon, size: 40, color: Colors.grey),
    ),
    label: "",
    activeIcon: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          
          Colors.purple.withValues(alpha: 0.2),
          Colors.black,

        ],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter
        ),
        borderRadius: BorderRadius.circular(10)
      ),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon, size: 40),
        style: IconButton.styleFrom(
          
        ),
      ),
    ),
  );
}
