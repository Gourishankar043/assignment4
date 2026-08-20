import 'package:assignment4/database/database_helper.dart';
import 'package:assignment4/models/transaction_model.dart';

class TransactionRepository {
  final DatabaseHelper _databaseHelper=DatabaseHelper();

  Future<int>insertTransaction(TransactionModel transaction)async{
    return await _databaseHelper.insertTransaction(transaction);
  }
  Future<List<TransactionModel>>getTransactions()async{
    return await _databaseHelper.getTransactions();
  }
  Future<int>updateTransaction(TransactionModel transaction)async{
    return await _databaseHelper.updateTransaction(transaction);
  }
  Future<int>deleteTransaction(int id)async{
    return await _databaseHelper.deleteTransaction(id);
}
}