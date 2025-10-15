import 'package:animated_drawer/models/categories.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MealScreen extends StatefulWidget {
  const MealScreen({super.key});

  @override
  State<MealScreen> createState() => _MealScreenState();
}

class _MealScreenState extends State<MealScreen> {
  final List<Categories> categories = categoriesList;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: const MenuDrawer(),
        backgroundColor: Colors.transparent,
        actions: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.symmetric(horizontal: 8),
            width: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Location",
                  style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                ),
                Icon(Icons.location_on, size: 15, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: SizedBox(
            height: 800,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                Text("Good Evening! Justin", style: TextStyle(fontSize: 20)),
                Text("Grab your", style: TextStyle(fontSize: 30)),
                Text(
                  "delicious meal!",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                searchFoodWidget(context),
                moreWidget(context, "Explore categories"),
                categoriesListViewWidget(context, categories),
                moreWidget(context, "Most Popular"),
                mostPopularListViewWidget(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget mostPopularListViewWidget(BuildContext context) {
  return 
  SizedBox(
    height: 300,
    child: MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
       
        scrollDirection: Axis.vertical,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 15),
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(
                            "https://previews.123rf.com/images/gbh007/gbh0071408/gbh007140800039/30406006-pepperoni-pizza-on-white-background.jpg",
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "5 Pepper",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Mixed Pizza",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
    
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$129",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Icon(Icons.favorite, color: Colors.pink, size: 16),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                right: 25,
                child: ClipPath(
                  clipper: RatingCurve(),
                  child: Container(
                    padding: const EdgeInsets.only(top: 8),
                    height: 50,
                    width: 25,
                    color: Colors.yellow,
                    child: Column(
                      children: const [
                        Icon(Icons.star_outline, size: 15),
                        Text("4.5", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

Widget categoriesListViewWidget(
  BuildContext context,
  List<Categories> categories,
) {
  return SizedBox(
    height: 130,
    width: double.infinity,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final categorie = categories[index];
        return Container(
          width: 80,
          margin: EdgeInsets.only(right: 15),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(categorie.image),
              ),

              Text(categorie.text, style: TextStyle(fontSize: 15)),
            ],
          ),
        );
      },
    ),
  );
}

Widget moreWidget(BuildContext context, String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      InkWell(
        onTap: () {},
        child: Icon(Icons.more_horiz, color: Colors.black),
      ),
    ],
  );
}

Widget searchFoodWidget(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,

    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 13),
        height: 45,
        width: 240,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
        ),
        child: TextField(
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search, color: Colors.black),
            hintText: 'Restaurents,Foods',
            hintStyle: TextStyle(color: Colors.grey[200], fontSize: 13),
          ),
        ),
      ),
      Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Icon(Icons.tune, color: Colors.black),
      ),
    ],
  );
}

class RatingCurve extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.5,
      size.width,
      size.height,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: () {
      ZoomDrawer.of(context)!.toggle();
    }, icon: Icon(Icons.menu));
  }
}
