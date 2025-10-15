
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );
  List<Map<String, dynamic>> brands = [
    {'logo': 'beats.png', 'name': 'Beats'},
    {'logo': 'jbl.png', 'name': 'JBL'},
    {'logo': 'sennheiser.png', 'name': 'Sennheiser'},
    {'logo': 'sony.png', 'name': 'Sony'},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return  Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap: (){
              ZoomDrawer.of(context)!.toggle();
            },
            child: Icon(Icons.menu)),
          centerTitle: true,
          title: Text(
            'Headphone',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          actions: [
            Icon(Icons.qr_code_scanner),
            const SizedBox(width: 10),
            Icon(Icons.shopping_bag_outlined),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: size.height * 0.09,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search here',
                          filled: true,
                          fillColor: const Color.fromRGBO(240, 246, 246, 1),
                          suffixIcon: Icon(Icons.search, size: 30),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              width: 1,
                              color: Colors.transparent,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              width: 1,
                              color: Colors.transparent,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.mic_none, size: 30),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Choose Brand',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: size.height * 0.16,
              margin: EdgeInsets.only(left: 10),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final brand = brands[index];
                  final size1 = MediaQuery.of(context).size;
                  return Container(
                    width: size1.width * 0.3,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(240, 246, 246, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            'assets/${brand['logo']}',
                            height: size.height * 0.1,
                            width: size.width * 0.15,
                          ),
                          Text(
                            brand['name'],
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: 10);
                },
                itemCount: brands.length,
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              height: size.height * 0.05,
              child: TabBar(
                tabAlignment: TabAlignment.start,
                controller: _tabController,
                isScrollable: true,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  'Popular',
                  'Disccount',
                  'Exclusive',
                ].map((e) => Text(e)).toList(),
              ),
            ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  Container(child: PopularHeadpohnes()),
                  Container(child: DiscountHeadpohnes()),
                  Container(child: Center(child: Text('Exclusive'))),
                ],
              ),
            ),
          ],
        ),
      
    );
  }
}

class DiscountHeadpohnes extends StatelessWidget {
  const DiscountHeadpohnes({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    List<Map<String, dynamic>> headphones = [
      {
        'img': 'head_blue.png',
        'name': 'Noise Cancelling Headphone',
        'price': 249.5,
      },
      {
        'img': 'head_desert.png',
        'name': 'Classic All-Day Headphone',
        'price': 300.0,
      },
      {'img': 'head_purple.png', 'name': 'NewTrending', 'price': 255.6},
      {'img': 'head_blue.png', 'name': 'Sony', 'price': 270.9},
    ];
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 3 / 4.5,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      itemCount: headphones.length,
      itemBuilder: (context, index) {
        final headphone = headphones[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  height: size.height * 0.2,
                  width: size.width,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(240, 246, 246, 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.asset(
                    'assets/${headphone['img']}',
                    height: size.height * 0.2,
                    width: size.height * 0.2,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 10,
                  child: ClipPath(
                    clipper: DiscountClipper(),
                    child: Container(
                      height: size.height * 0.07,
                      width: size.width * 0.09,
                      color: Colors.amber,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            '10%',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'off',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Text('${headphone['name']}', style: TextStyle(fontSize: 18)),
            Text(
              '\$ ${headphone['price']}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
          ],
        );
      },
    );
  }
}

class DiscountClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width / 2, size.height - 10);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper oldClipper) {
    return false;
  }
}

class PopularHeadpohnes extends StatelessWidget {
  const PopularHeadpohnes({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    List<Map<String, dynamic>> headphones = [
      {
        'img': 'head_blue.png',
        'name': 'Noise Cancelling Headphone',
        'price': 249.5,
      },
      {
        'img': 'head_desert.png',
        'name': 'Classic All-Day Headphone',
        'price': 300.0,
      },
      {'img': 'head_purple.png', 'name': 'NewTrending', 'price': 255.6},
      {'img': 'head_blue.png', 'name': 'Sony', 'price': 270.9},
    ];
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 3 / 4.5,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      itemCount: headphones.length,
      itemBuilder: (context, index) {
        final headphone = headphones[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              height: size.height * 0.2,
              width: size.width,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(240, 246, 246, 1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                'assets/${headphone['img']}',
                height: size.height * 0.2,
                width: size.height * 0.2,
              ),
            ),
            Text('${headphone['name']}', style: TextStyle(fontSize: 18)),
            Text(
              '\$ ${headphone['price']}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
          ],
        );
      },
    );
  }
}
