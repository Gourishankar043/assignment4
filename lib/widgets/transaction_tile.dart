import 'package:assignment4/bloc/transaction_bloc.dart';
import 'package:assignment4/bloc/transaction_event.dart';
import 'package:assignment4/models/transaction_model.dart';
import 'package:assignment4/screens/edit_transaction_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionTile({
    super.key,
    required this.transaction,
  });

  IconData getIcon() {
    final title = transaction.title.toLowerCase();

    if (title.contains("salary")) {
      return Icons.account_balance_wallet_rounded;
    }

    if (title.contains("grocery") ||
        title.contains("shopping") ||
        title.contains("amazon")) {
      return Icons.shopping_bag_rounded;
    }

    if (title.contains("coffee")) {
      return Icons.coffee_rounded;
    }

    if (title.contains("petrol")) {
      return Icons.local_gas_station_rounded;
    }

    if (title.contains("rent")) {
      return Icons.home_rounded;
    }

    if (title.contains("movie")) {
      return Icons.movie_rounded;
    }

    if (title.contains("internet")) {
      return Icons.wifi_rounded;
    }

    return transaction.type == "Income"
        ? Icons.arrow_downward_rounded
        : Icons.arrow_upward_rounded;
  }

  Color getAvatarColor() {
    return transaction.type == "Income"
        ? Colors.green.shade100
        : Colors.red.shade100;
  }

  Color getAmountColor() {
    return transaction.type == "Income"
        ? Colors.green
        : Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditTransactionScreen(
                transaction: transaction,
              ),
            ),
          );

          if (context.mounted) {
            context
                .read<TransactionBloc>()
                .add(LoadTransactions());
          }
        },
        onLongPress: () {
          showDialog(
            context: context,
            builder: (_) {
              return AlertDialog(
                title: const Text("Delete Transaction"),
                content: const Text(
                  "Are you sure you want to delete this transaction?",
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TransactionBloc>().add(
                        DeleteTransaction(
                          transaction.id!,
                        ),
                      );

                      Navigator.pop(context);
                    },
                    child: const Text("Delete"),
                  ),
                ],
              );
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: getAvatarColor(),
                child: Icon(
                  getIcon(),
                  color: getAmountColor(),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      transaction.date,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "${transaction.type == "Income" ? "+" : "-"} ₹${transaction.amount.toStringAsFixed(2)}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  color: getAmountColor(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}