import 'package:flutter/material.dart';

class TicketUI extends StatefulWidget {
  const TicketUI({super.key});

  @override
  State<TicketUI> createState() => _TicketUIState();
}

class _TicketUIState extends State<TicketUI> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 170, 217, 241),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          'Tickets',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemBuilder: (context, index) {
          return Container(
            height: size.height * 0.2,
            width: double.infinity,
            color: Colors.red,
            child: Stack(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        color: Colors.red,
                        alignment: Alignment.center,
                        child: RotatedBox(
                          quarterTurns: 3,

                          child: Text(
                            'Movie #$index',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        color: Colors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ticket Title #$index',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: size.width * 0.25,
                                    height: size.height * 0.09,
                                    color: Colors.grey.shade300,
                                  ),

                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      metaData(
                                        Icons.calendar_today,
                                        '10 march 2025 00.00',
                                      ),
                                      metaData(
                                        Icons.location_on_outlined,
                                        'Certification Value',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    'assets/bar_code.jpg',
                                    fit: BoxFit.contain,
                                    width: size.width * 0.25,
                                    height: size.height * 0.05,
                                  ),

                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.check_circle,
                                      color: Colors.blue,
                                    ),
                                    label: Text(
                                      'buy tickets'.toUpperCase(),
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue[50],
                                      side: BorderSide(
                                        width: 2,
                                        color: Colors.blue
                                      )
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                CustomPaint(
                  painter: SideCutDesign(),
                  child: SizedBox(
                    height: size.height * 0.2,
                    width: double.infinity,
                  ),
                ),
                CustomPaint(
                  painter: DottedIntialPath(),
                  child: SizedBox(
                    height: size.height * 0.2,
                    width: double.infinity,
                  ),
                ),
                CustomPaint(
                  painter: DottedMiddlePath(),
                  child: SizedBox(
                    height: size.height * 0.2,
                    width: double.infinity,
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 10);
        },
        itemCount: 5,
      ),
    );
  }

  Widget metaData(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon),
        Text(
          text,
          style: TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
class DottedMiddlePath extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth=4;
    double dashSpace=4;
    double startY=10;

    final paint=Paint()
    ..color=Color.fromARGB(255, 170, 217, 241)
    ..strokeWidth=1;
    
    while(startY<size.height-10){
      canvas.drawCircle(Offset(size.width/5, startY), 3, paint);
      startY+=dashWidth+dashSpace;
    }
  }
   @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
class DottedIntialPath extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth=3;
    double dashSpace=4;
    double startY=10;

    final paint=Paint()
    ..color=Color.fromARGB(255, 170, 217, 241)
    ..strokeWidth=1;
    
    while(startY<size.height-10){
      canvas.drawCircle(Offset(0, startY), 2, paint);
      startY+=dashWidth+dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}


class SideCutDesign extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var w = size.width;
    var h = size.height;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(0, h / 2), radius: 18),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );

    canvas.drawArc(
      Rect.fromCircle(center: Offset(w, h / 2), radius: 18),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );

    canvas.drawArc(
      Rect.fromCircle(center: Offset(w / 5, 0), radius: 8),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w / 5, h), radius: 8),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(0, 0), radius: 8),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(0, h), radius: 8),
      0,
      10,
      false,
      Paint()
        ..style = PaintingStyle.fill
        ..color = Color.fromARGB(255, 170, 217, 241),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
