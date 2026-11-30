import 'package:flutter/material.dart';
import 'package:theory_w10/data/expenseData.dart';
import 'package:theory_w10/model/Expense.dart';

class Expensesscreen extends StatefulWidget {
  const Expensesscreen({super.key});

  @override
  State<Expensesscreen> createState() => _ExpensesscreenState();
}

class _ExpensesscreenState extends State<Expensesscreen> {
  final List<Expense> _allExpenses =
      expenseData; // will solve this problem later
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text("Ronan-The-Best Expense App")),
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 213, 242, 255),
        ),
        child: ListView.builder(
          itemCount: _allExpenses.length,
          itemBuilder: (context, i) => ExpenseCard(expense: _allExpenses[i]),
        ),
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});
  final Expense expense;
  

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListTile(
        tileColor: const Color.fromARGB(255, 255, 45, 45),
        
        title: Text(expense.title),
        subtitle: Text("${expense.date}"),
        trailing: Text("${expense.amount}"),
        
      ),
    );
  }
}
