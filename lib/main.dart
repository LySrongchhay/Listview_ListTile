import 'package:flutter/material.dart';
import 'package:theory_w10/model/Expense.dart';
import 'package:theory_w10/ui/expensesScreen.dart';

void main() {
  Expense e1 = Expense(
    amount: 10,
    title: "piano",
    category: Category.leisure,
    date: DateTime.now(),
  );

  print(e1);
  return runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Expensesscreen(),
  ));
}
