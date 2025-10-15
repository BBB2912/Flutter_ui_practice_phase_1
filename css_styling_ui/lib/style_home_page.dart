import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

class StyledWidgetHome extends StatefulWidget {
  const StyledWidgetHome({super.key});

  @override
  State<StyledWidgetHome> createState() => _StyledWidgetHomeState();
}

class _StyledWidgetHomeState extends State<StyledWidgetHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 50, 73, 113),
      body: <Widget>[
        appBar(),
        titleWidget('Featured'),
        featuredProducts(),
        titleWidget('Trending'),
        trendingProducts(),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start,mainAxisAlignment: MainAxisAlignment.spaceBetween).padding(horizontal: 25,vertical: 45),
    );
  }


  Widget trendingProducts() {
    return ListView.builder(
      itemCount: 5,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return <Widget>[
          <Widget>[Icon(Icons.favorite).padding(all:15).alignment(Alignment.topRight)]
              .toStack()
              .decorated(
                color: Color.fromARGB(255, 252, 217, 149),
                borderRadius: BorderRadius.circular(20),
              )
              .height(180)
              .width(140)
              .padding(right: 10),
          Text("Fossile".toUpperCase()),
          Text("Watch Name".toUpperCase()).fontSize(20).fontWeight(FontWeight.w500)
        ].toColumn(crossAxisAlignment: CrossAxisAlignment.start,mainAxisAlignment: MainAxisAlignment.spaceBetween);
      },
    ).height(230).width(double.infinity);
  }

  Widget featuredProducts() {
    return <Widget>[
      <Widget>[
            const Text('WSD-00').textColor(Colors.brown),
            Text('Wishdoit'.toUpperCase())
                .letterSpacing(3)
                .textColor(Color.fromARGB(255, 50, 73, 113))
                .fontSize(22)
                .fontWeight(FontWeight.w500),
            const Text(
                  'Fashion Men Quartz Watch Luxury Leather Strap Waterproof',
                )
                .textColor(Color.fromARGB(255, 50, 73, 113))
                .fontSize(10)
                .width(100),
            const SizedBox(height: 4),
            const Text('Buy now', textAlign: TextAlign.center)
                .fontSize(18)
                .textColor(Colors.brown)
                .padding(horizontal: 10, vertical: 2)
                .decorated(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
          ]
          .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
          .padding(vertical: 20, left: 20),
    ].toRow().decorated(
      color: Color.fromARGB(255, 252, 217, 149),
      borderRadius: BorderRadius.circular(20),
    );
  }

  Widget titleWidget(String title) {
    return <Widget>[
      Text(title.toUpperCase()).letterSpacing(5),
      Text(
        'Products'.toUpperCase(),
      ).letterSpacing(5).fontSize(22).fontWeight(FontWeight.w600),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget appBar() {
    return <Widget>[
      const Icon(Icons.menu),
      <Widget>[
        const Icon(Icons.search),
        const SizedBox(width: 20),
        const Icon(Icons.shopping_cart),
      ].toRow(),
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween);
  }
}
