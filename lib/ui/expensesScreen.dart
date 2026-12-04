import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:theory_w10/data/expenseData.dart';
import 'package:theory_w10/model/Expense.dart';
import 'package:theory_w10/ui/expenses_form.dart';

var format = DateFormat.yMd();

class Expensesscreen extends StatefulWidget {
  const Expensesscreen({super.key});

  @override
  State<Expensesscreen> createState() => _ExpensesscreenState();
}

class _ExpensesscreenState extends State<Expensesscreen> {
  final List<Expense> _allExpenses = expenseData;
  void addExpense() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => ExpensesForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text("Ronan-The-Best Expense App")),
        actions: [
          IconButton(onPressed: () => {addExpense()}, icon: Icon(Icons.add)),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 213, 242, 255),
      body: Container(
        padding: EdgeInsets.all(20),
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
    Icon displayIcon() {
      switch (expense.category) {
        case Category.food:
          return Icon(Icons.local_dining_rounded);
        case Category.travel:
          return Icon(Icons.airplanemode_on_outlined);
        case Category.leisure:
          return Icon(Icons.airline_seat_recline_extra_rounded);
        case Category.work:
          return Icon(Icons.work_outline_sharp);
      }
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),

      child: ListTile(
        tileColor: Colors.white,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: displayIcon(),
        title: Text(expense.title),
        subtitle: Text(format.format(expense.date)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("${expense.amount}"),
            Icon(Icons.attach_money_rounded),
          ],
        ),
      ),
    );
  }
}
