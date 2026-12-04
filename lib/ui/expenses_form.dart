import 'package:flutter/material.dart';

class ExpensesForm extends StatefulWidget {
  const new({super.key});

  @override
  State<ExpensesForm> createState() => _ExpensesFormState();
}

class _ExpensesFormState extends State<ExpensesForm> {
  String title = "";
  TextEditingController amountController = TextEditingController();
  void onCancel(BuildContext context) {
    Navigator.pop(context);
  }

  void onAdd(BuildContext context) {
    print("Tile $title - amount = ${amountController.text}");
    Navigator.pop(context);
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(child: Text("New Expense", style: TextStyle(fontSize: 20))),
          TextField(
            onChanged: onTextPress,
            decoration: InputDecoration(label: Text("Title")),
          ),
          TextField(
            controller: amountController,
            decoration: InputDecoration(label: Text("Amount")),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => onCancel(context),
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () => onAdd(context),
                child: Text("Add"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void onTextPress(String newTitle) {
    setState(() {
      title = newTitle;
    });
  }
}
