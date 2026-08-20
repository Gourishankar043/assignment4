import 'package:assignment4/models/transaction_model.dart';

abstract class TransactionState {}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<TransactionModel> transactions;
  final String selectedFilter;

  TransactionLoaded(
      this.transactions, {
        this.selectedFilter = "All",
      });
}

class TransactionError extends TransactionState {
  final String message;

  TransactionError(this.message);
}