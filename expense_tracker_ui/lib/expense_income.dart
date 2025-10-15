import 'package:flutter/material.dart';

class ExpenseIncome extends StatefulWidget {
  const ExpenseIncome({super.key});

  @override
  State<ExpenseIncome> createState() => _ExpenseIncomeState();
}

class _ExpenseIncomeState extends State<ExpenseIncome> {
  final List itemList = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];
  String? selectedValue = 'August';
  @override
  Widget build(BuildContext context) {
    return Expanded(
    child: SizedBox(
      height: 240,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                expenseIncomeContainer(
                  context,
                  Colors.pink,
                  Colors.white,
                  Icons.arrow_upward,
                  "Expense",
                  "\$ 4100.00",
                ),
                const SizedBox(height: 10),
                expenseIncomeContainer(
                  context,
                  Colors.white,
                  Colors.pink,
                  Icons.arrow_downward,
                  "Income",
                  "\$ 2100.00",
                ),
              ],
            ),
            SizedBox(
              width: 160,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Day',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      Text(
                        'Week',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      Text(
                        'Month',
                        style: TextStyle(color: Colors.pink, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(
                      height: 10,
                    ),
                  Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      height: 28,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          value: selectedValue,
                          dropdownColor: Colors.black,
                          items: itemList.map<DropdownMenuItem<String>>((value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedValue=newValue!;
                            });
                          },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }
}
Widget expenseIncomeContainer(
  BuildContext context,
  Color color,
  Color textColor,
  IconData icon,
  String title,
  String price,
) {
  return Container(
    height: 50,
    width: 170,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(icon, color: textColor),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: textColor, fontSize: 15)),
            Text(price, style: TextStyle(color: textColor, fontSize: 18)),
          ],
        ),
      ],
    ),
  );
}
