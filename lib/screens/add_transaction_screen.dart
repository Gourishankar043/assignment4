import 'package:assignment4/bloc/transaction_bloc.dart';
import 'package:assignment4/bloc/transaction_event.dart';
import 'package:assignment4/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleController = TextEditingController();

  final TextEditingController amountController = TextEditingController();

  DateTime selectedDate = DateTime.now();

  String transactionType = "Income";
  String category = "Salary";

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void saveTransaction() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final transaction = TransactionModel(
      title: titleController.text.trim(),
      amount: double.parse(amountController.text.trim()),
      type: transactionType,
      category: category,
      date: DateFormat("dd MMM yyyy").format(selectedDate),
    );

    context.read<TransactionBloc>().add(AddTransaction(transaction));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Transaction")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter title";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Amount",
                  border: OutlineInputBorder(),
                  prefixText: "₹ ",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter amount";
                  }

                  if (double.tryParse(value) == null) {
                    return "Enter valid amount";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: transactionType,
                decoration: const InputDecoration(
                  labelText: "Transaction Type",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "Income", child: Text("Income")),

                  DropdownMenuItem(value: "Expense", child: Text("Expense")),
                ],
                onChanged: (value) {
                  setState(() {
                    transactionType = value!;

                    if (transactionType == "Income") {
                      category = "Salary";
                    } else {
                      category = "Food";
                    }
                  });
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),
                items: (transactionType == "Income"
                    ? const [
                  DropdownMenuItem(
                    value: "Salary",
                    child: Text("Salary"),
                  ),
                  DropdownMenuItem(
                    value: "Bonus",
                    child: Text("Bonus"),
                  ),
                  DropdownMenuItem(
                    value: "Freelance",
                    child: Text("Freelance"),
                  ),
                  DropdownMenuItem(
                    value: "Other",
                    child: Text("Other"),
                  ),
                ]
                    : const [
                  DropdownMenuItem(
                    value: "Food",
                    child: Text("Food"),
                  ),
                  DropdownMenuItem(
                    value: "Shopping",
                    child: Text("Shopping"),
                  ),
                  DropdownMenuItem(
                    value: "Bills",
                    child: Text("Bills"),
                  ),
                  DropdownMenuItem(
                    value: "Travel",
                    child: Text("Travel"),
                  ),
                  DropdownMenuItem(
                    value: "Entertainment",
                    child: Text("Entertainment"),
                  ),
                  DropdownMenuItem(
                    value: "Other",
                    child: Text("Other"),
                  ),
                ]),
                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Theme.of(context).dividerColor),
                ),
                leading: const Icon(Icons.calendar_today),
                title: Text(DateFormat("dd MMM yyyy").format(selectedDate)),
                trailing: TextButton(
                  onPressed: pickDate,
                  child: const Text("Change"),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: saveTransaction,
                  child: const Text("Save Transaction"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
