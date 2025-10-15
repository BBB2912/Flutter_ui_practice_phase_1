import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class WatchDetails extends StatefulWidget {
  const WatchDetails({super.key});

  @override
  State<WatchDetails> createState() => _WatchDetailsState();
}

class _WatchDetailsState extends State<WatchDetails> {
  String displayImage = 'Rolex.png';
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              height: 380,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple.shade900, Colors.black],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  mainAppBar(),
                  Wrap(
                    spacing: 20,
                    direction: Axis.vertical,
                    children: [
                      imageView('watch-h.png'),
                      imageView('Rolex.png'),
                      const SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              child: Container(
                padding: EdgeInsets.all(20),
                height: 480,
                width: width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: watchDetails(),
              ),
            ),

            Positioned(
              top: 30,
              left: 20,
              child: Image.asset(
                'assets/$displayImage',
                fit: BoxFit.contain,
                height: 500,
                width: 300,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget watchDetails() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Modern', style: TextStyle(color: Colors.grey, fontSize: 18)),
            Icon(Icons.favorite, color: Colors.grey, size: 30),
          ],
        ),
        Text(
          'Boss Quartz Silicon Watch With Platinum Strap',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400),
        ),
        Material(
          shadowColor: Colors.grey,
          elevation: 8,
          borderRadius: BorderRadius.circular(12),
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              strokeWidth: 1.3,
              radius: Radius.circular(12),
              dashPattern: [4, 3],
            ),
            child: Container(
              height: 80,
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Brand',
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                      Text(
                        'Price',
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                      Text(
                        'Warranty',
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Boss',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '\$150',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '2 years',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Description',
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Loreum ipsum is the litrally dump text of printing and typetesting industry',
              style: TextStyle(color: Colors.grey.shade700, fontSize: 18),
            ),
          ],
        ),

        Container(
          width: 400,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            'Buy Now',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget imageView(String image) {
    return GestureDetector(
      onTap: () {
        setState(() {
          displayImage = image;
        });
      },
      child: CircleAvatar(
        radius: 36,
        backgroundColor: Colors.white,
        child: Image(image: AssetImage('assets/$image')),
      ),
    );
  }

  Widget mainAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Icon(Icons.arrow_back, color: Colors.white, size: 30),
        ),
        Row(
          children: [
            Icon(Icons.menu, color: Colors.white, size: 30),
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
