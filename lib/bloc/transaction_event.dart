import 'package:assignment4/models/transaction_model.dart';

abstract class TransactionEvent {}
class LoadTransactions extends TransactionEvent {}
class AddTransaction extends TransactionEvent {
  final TransactionModel transaction;

  AddTransaction(this.transaction);
}
class UpdateTransaction extends TransactionEvent {
  final TransactionModel transaction;

  UpdateTransaction(this.transaction);
}
class DeleteTransaction extends TransactionEvent {
  final int id;

  DeleteTransaction(this.id);
}
class FilterTransactions extends TransactionEvent {
  final String filter;

  FilterTransactions(this.filter);
}