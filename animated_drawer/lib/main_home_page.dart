import 'package:animated_drawer/watch_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage>
    with TickerProviderStateMixin {
  late final TabController _tabController;
  double _rating = 2;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> watches = [
    {'icon': Icons.watch, 'text': 'Watcher'},
    {'icon': Icons.alarm, 'text': 'Watcher'},
    {'icon': Icons.punch_clock, 'text': 'Watcher'},
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.grey[200],
        body: Column(
          children: [
            SizedBox(
              height: 310,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [sideBarList(), watchAdsContainer()],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      'Category',
                      style: TextStyle(
                        height: 0.8,
                        fontSize: 80,
                        letterSpacing: 5,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Category',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TabBar(
                        controller: _tabController,
                        labelPadding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 7.5,
                        ),
                        tabs: [
                          tabBarTitle('All'),
                          tabBarTitle('Clasic'),
                          tabBarTitle('Analog'),
                          tabBarTitle('Digital'),
                        ],
                      ),
                      SingleChildScrollView(
                        child: Container(
                          height: 370,
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              allWatchesList(),
                              const Center(child: Text('Classic')),
                              const Center(child: Text('Analog')),
                              const Center(child: Text('Digital')),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      
    );
  }

  Widget allWatchesList() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (ctx) => WatchDetails()));
            },
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage('assets/Rolex.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.amber,
                        child: Icon(Icons.favorite_border, size: 15),
                      ),
                      const SizedBox(width: 5),
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.shopping_cart, size: 15),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 60,
                        height: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '\$150',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      StarRating(
                        rating: _rating,
                        color: Colors.amber,
                        allowHalfRating: false,
                        size: 15,
                        onRatingChanged: (rating) {
                          setState(() {
                            _rating = rating;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget tabBarTitle(String title) {
    return Container(
      height: 30,
      width: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(40),
          right: Radius.circular(40),
        ),
        color: Colors.deepPurple.shade900,
      ),
      child: Text(title, style: TextStyle(color: Colors.white)),
    );
  }

  Widget watchAdsContainer() {
    return Container(
      padding: EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade900, Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(150),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: (){
                    ZoomDrawer.of(context)!.toggle();
                },
                child: Icon(Icons.menu, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 10),
              Icon(Icons.search, color: Colors.white, size: 30),
              const SizedBox(width: 10),
              Icon(Icons.shopping_cart, color: Colors.white, size: 30),
            ],
          ),
          Text(
            'Grand Sale, Starts Now',
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
          RichText(
            text: const TextSpan(
              text: "15%",
              style: TextStyle(
                fontSize: 27,
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
              children: [
                TextSpan(
                  text: "off",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 150,
            width: 280,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/watch-h.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget sideBarList() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, top: 20),
          child: RichText(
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
        ),

        SizedBox(
          height: 240,
          width: 70,
          child: ListView.builder(
            itemCount: watches.length,
            itemBuilder: (context, index) {
              final watch = watches[index];
              return Container(
                margin: EdgeInsets.only(bottom: 15),
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.horizontal(
                    right: Radius.circular(12),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [Icon(watch['icon']), Text(watch['text'])],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
