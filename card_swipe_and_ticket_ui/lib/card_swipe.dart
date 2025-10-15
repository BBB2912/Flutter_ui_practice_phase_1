import 'package:flutter/material.dart';
import 'package:swipe_deck/swipe_deck.dart';

class CardSwipeUI extends StatefulWidget {
  const CardSwipeUI({super.key});

  @override
  State<CardSwipeUI> createState() => _CardSwipeUIState();
}

class _CardSwipeUIState extends State<CardSwipeUI> {
  List<List<Color>> gradients = [
    [
      Color(0xFF2193b0), // Light Blue
      Color(0xFF6dd5ed), // Aqua
    ],
    [
      Color(0xFFee9ca7), // Pink
      Color(0xFFffdde1), // Soft Peach
    ],
    [
      Color(0xFF4568dc), // Indigo
      Color(0xFFb06ab3), // Purple
    ],
    [
      Color(0xFF614385), // Deep Violet
      Color(0xFF516395), // Muted Blue
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Center(
        child: SwipeDeck(
          startIndex: 0,
          emptyIndicator: Container(child: Center(child: Text('Nothing here'))),
          cardSpreadInDegrees: 5,
          onSwipeLeft: () {},
          onSwipeRight: () {},
          onChange: (index) {},
          widgets: gradients.map((colors) => paymentCard(colors)).toList(),
        ),
      ),
    );
  }

  Widget paymentCard(List<Color> colors) {
    return Container(

      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Text(
                'BANK',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('2334 3453 7689 8978',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500
              ),),
              Text('24/90',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),)
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('CASHHOLDER',style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w800
              ),),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.amber.withValues(alpha: 0.5),
                    ),
                    Transform(
                      
                      transform:  Matrix4.translationValues(10,0,0),
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.red.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
