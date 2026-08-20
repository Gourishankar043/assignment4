import 'package:assignment4/bloc/transaction_bloc.dart';
import 'package:assignment4/bloc/transaction_event.dart';
import 'package:assignment4/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class EditTransactionScreen extends StatefulWidget {
  final TransactionModel transaction;

  const EditTransactionScreen({
    super.key,
    required this.transaction,
  });

  @override
  State<EditTransactionScreen> createState() =>
      _EditTransactionScreenState();
}

class _EditTransactionScreenState
    extends State<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController amountController;

  late DateTime selectedDate;
  late String transactionType;
  late String category;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.transaction.title);

    amountController =
        TextEditingController(
          text: widget.transaction.amount.toString(),
        );

    transactionType = widget.transaction.type;
    category = widget.transaction.category;

    selectedDate =
        DateFormat("dd MMM yyyy").parse(widget.transaction.date);
  }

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

  void updateTransaction() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final transaction = TransactionModel(
      id: widget.transaction.id,
      title: titleController.text.trim(),
      amount: double.parse(amountController.text),
      type: transactionType,
      category: category,
      date: DateFormat("dd MMM yyyy").format(selectedDate),
    );

    context.read<TransactionBloc>().add(
      UpdateTransaction(transaction),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Transaction"),
      ),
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
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter amount";
                  }

                  if (double.tryParse(value) == null) {
                    return "Invalid amount";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                initialValue: transactionType,
                decoration: const InputDecoration(
                  labelText: "Transaction Type",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Income",
                    child: Text("Income"),
                  ),
                  DropdownMenuItem(
                    value: "Expense",
                    child: Text("Expense"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    transactionType = value!;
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
                items: const [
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
                    value: "Salary",
                    child: Text("Salary"),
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
                ],
                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(
                  DateFormat("dd MMM yyyy").format(selectedDate),
                ),
                trailing: TextButton(
                  onPressed: pickDate,
                  child: const Text("Change"),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: updateTransaction,
                  child: const Text("Update Transaction"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}