import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomepageState();
}

class _HomepageState extends State<HomePage> with TickerProviderStateMixin {
  List<String> tabs = ['Economy', 'Business', 'Analysis'];
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Search Results',
          style: TextStyle(
            color: Colors.green[900],
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.grey.shade200,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.chevron_left, color: Colors.green[900], size: 30),
          style: IconButton.styleFrom(
            backgroundColor: Colors.green[900]!.withValues(alpha: 0.2),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_none,
              color: Colors.green[900],
              size: 30,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.green[900]!.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          flightAvilability(),
          TabBar(
            controller: _tabController,
            unselectedLabelColor: Colors.green[700]!.withValues(alpha: 0.3),
            indicatorWeight: 0.0,
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.green[900],
            ),
            labelPadding: EdgeInsets.only(left: 20, right: 20),
            indicatorSize: TabBarIndicatorSize.label,
            dragStartBehavior: DragStartBehavior.start,
            dividerHeight: 0,
            tabAlignment: TabAlignment.center,
            isScrollable: true,
            onTap: (value) {
              setState(() {
                selectedIndex = value;
              });
            },
            tabs: tabs.map((tab) {
              return Container(
                height: 50,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: tabs.indexOf(tab) == selectedIndex
                      ? Colors.green[900]
                      : Colors.green[700]!.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text(
                    tab,
                    style: TextStyle(
                      fontSize: 18,
                      color: tabs.indexOf(tab) == selectedIndex
                          ? Colors.white
                          : Colors.green.shade900,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          SingleChildScrollView(
            child: Container(
              height: 500,

              child: TabBarView(
                controller: _tabController,
                children: [
                  flightCard(),
                  Center(
                    child: Text(
                      'Business',
                      style: TextStyle(color: Colors.green[900]),
                    ),
                  ),
                  Center(
                    child: Text(
                      'Analysis',
                      style: TextStyle(color: Colors.green[900]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget flightCard() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.3,
          width: double.infinity,
          child: Stack(
            children: [
              ClipPath(
                clipper: FlightCardDesign(radius: 20),
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.green.shade900,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: timeLocation('12:30', 'dhaka')),
                            Expanded(
                              child: CustomPaint(
                                painter: DottedCurve(),
                                child: Container(
                                  height: MediaQuery.of(context).size.height,
                                  width: MediaQuery.of(context).size.width,

                                  child: const RotatedBox(
                                    quarterTurns: 1,
                                    child: Icon(
                                      Icons.flight,
                                      color: Colors.amber,
                                      size: 30,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: timeLocation('11:30', 'Otwaka')),
                          ],
                        ),
                      ),
                      Expanded(child: Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          Expanded(child: Container(
                            alignment: Alignment.center,
                            child: Text('Emirates',style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight:FontWeight.w400 
                            ),),
                          )),
                          Expanded(child: Container(
                            alignment: Alignment.center,
                            child: Text('\$ 120',style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight:FontWeight.w900 
                            ),),
                          ))
                        ],),
                      )),
                    ],
                  ),
                ),
              ),
              CustomPaint(
                painter: DottedLine(radius: 10),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: MediaQuery.of(context).size.width,
                ),
              ),
              Positioned(
                bottom: 70,
                left: 150,
                child: Container(
                  width: 70,
                  height: 30,
                  alignment: Alignment.center,
                  color: Colors.green.shade900,
                  child: Text('20h 20m', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 10);
      },
      itemCount: 5,
    );
  }

  Widget timeLocation(String time, String location) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          time,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          location,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget flightAvilability() {
    return Container(
      height: 150,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              '251 Flight Avilable',
              style: TextStyle(
                color: Colors.green[900],
                fontSize: 30,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          SizedBox(
            width: 200,
            height: 100,
            child: Image.asset(
              'assets/map_img.png',
              fit: BoxFit.cover,
              color: Colors.green[900],
            ),
          ),
        ],
      ),
    );
  }
}

class DottedCurve extends CustomPainter {
  @override
  void paint(Canvas canvs, Size size) {
    var h = size.height;
    var w = size.width;

    var sp = Offset(0, h - 70);
    var cp1 = Offset(w / 5, h / 5);
    var cp2 = Offset(4 * w / 5, h / 5);
    var ep = Offset(w, h - 70);

    var path = Path();
    path.moveTo(sp.dx, sp.dy);
    path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, ep.dx, ep.dy);
    var curvePath = dashPath(path, dashArray: CircularIntervalList([2, 4]));
    canvs.drawPath(
      curvePath,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class DottedLine extends CustomPainter {
  double radius;
  DottedLine({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 3;
    double dashSpace = 4;
    double startX = radius;

    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1;
    while (startX < size.width - radius) {
      canvas.drawLine(
        Offset(startX, size.height / 1.5),
        Offset(startX + dashWidth, size.height / 1.5),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class FlightCardDesign extends CustomClipper<Path> {
  FlightCardDesign({required this.radius});
  final double radius;

  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);

    path.addOval(
      Rect.fromCircle(center: Offset(0.0, size.height / 1.5), radius: radius),
    );
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width, size.height / 1.5),
        radius: radius,
      ),
    );
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
