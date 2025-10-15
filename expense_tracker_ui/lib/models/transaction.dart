import 'package:flutter/material.dart';

class Transaction {
  final IconData icon;
  final String title, date;
  final int amount;

  const Transaction({
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
  });
}

final availableTransactions = [
  Transaction(
    icon: Icons.fastfood,
    title: "Food Delivery",
    date: "Oct 5, 2025",
    amount: -450,
  ),
  Transaction(
    icon: Icons.local_gas_station,
    title: "Fuel",
    date: "Oct 4, 2025",
    amount: -1200,
  ),
  Transaction(
    icon: Icons.attach_money,
    title: "Salary Credit",
    date: "Oct 3, 2025",
    amount: 28000,
  ),
  Transaction(
    icon: Icons.shopping_bag,
    title: "Amazon Purchase",
    date: "Oct 2, 2025",
    amount: -899,
  ),
  Transaction(
    icon: Icons.coffee,
    title: "Coffee Shop",
    date: "Oct 2, 2025",
    amount: -120,
  ),
  Transaction(
    icon: Icons.receipt_long,
    title: "Electricity Bill",
    date: "Oct 1, 2025",
    amount: -1350,
  ),
  Transaction(
    icon: Icons.phone_android,
    title: "Mobile Recharge",
    date: "Sep 30, 2025",
    amount: -249,
  ),
  Transaction(
    icon: Icons.movie,
    title: "Movie Tickets",
    date: "Sep 29, 2025",
    amount: -600,
  ),
  Transaction(
    icon: Icons.health_and_safety,
    title: "Health Insurance",
    date: "Sep 28, 2025",
    amount: -2500,
  ),
  Transaction(
    icon: Icons.card_giftcard,
    title: "Gift Received",
    date: "Sep 25, 2025",
    amount: 1500,
  ),
];
