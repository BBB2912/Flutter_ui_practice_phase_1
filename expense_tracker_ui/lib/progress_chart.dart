import 'package:expense_tracker_ui/models/percentage.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CircleProgressChart extends StatefulWidget {
  const CircleProgressChart({super.key});

  @override
  State<CircleProgressChart> createState() => _CircleProgressChartState();
}

class _CircleProgressChartState extends State<CircleProgressChart> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: percentageList.length,
        itemBuilder: (context, index) {
          final percentageListItem = percentageList[index];
          return Container(
            margin: EdgeInsets.only(right: 10),
            width: 85,
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 6),
                CircularPercentIndicator(
                  radius: 25,
                  lineWidth: 5,
                  percent: percentageListItem.percent / 100,

                  progressColor: Colors.purple,
                  backgroundWidth: 3,
                  center: Text('${percentageListItem.percent} %',style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),),
                ),
                const SizedBox(height: 4),
                Text(
                  percentageListItem.categories,
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
                Text(
                  '\$ ${percentageListItem.price}',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
