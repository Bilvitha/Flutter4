import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: BudgetCalculator(),
  ));
}

class BudgetCalculator extends StatefulWidget {
  @override
  State<BudgetCalculator> createState() => _BudgetCalculatorState();
}

class _BudgetCalculatorState extends State<BudgetCalculator> {
  // State variables 
  final _formKey = GlobalKey<FormState>();

  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _othersController = TextEditingController();

  String _result = "";

  void _calculateBalance() {
    if (_formKey.currentState!.validate()) {
      double income = double.tryParse(_incomeController.text) ?? 0.0;
      double rent = double.tryParse(_rentController.text) ?? 0.0;
      double food = double.tryParse(_foodController.text) ?? 0.0;
      double transport = double.tryParse(_transportController.text) ?? 0.0;
      double others = double.tryParse(_othersController.text) ?? 0.0;

      double balance = income - (rent + food + transport + others);
      String message = "";

      if (balance < 0) {
        message = "You are overspending!";
      } else {
        message = "You are saving money";
      }

      // update the result in UI
      setState(() {
        _result = "Remaining Balance: ₹${balance.toStringAsFixed(2)}\n$message";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Budget Calculator'),
          backgroundColor: Colors.teal,
        ),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _incomeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Monthly Income',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter income';
                    }
                    if (double.tryParse(value) == null || double.parse(value) <= 0) {
                      return 'Enter valid positive number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _rentController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Rent/EMI',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter rent';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter valid number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _foodController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Food Expenses',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter food expenses';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter valid number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _transportController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Transport Expenses',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter transport expenses';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter valid number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _othersController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Other Expenses',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter other expenses';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter valid number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: _calculateBalance,
                  child: Text('Calculate Balance'),
                ),
                SizedBox(height: 20),
                Text(
                  _result,
                  style: TextStyle(
                    fontSize: 16,
                    color: _result.contains("overspending")
                        ? Colors.red
                        : Colors.green,
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
