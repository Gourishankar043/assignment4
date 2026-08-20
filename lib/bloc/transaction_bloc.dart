import 'package:assignment4/bloc/transaction_event.dart';
import 'package:assignment4/bloc/transaction_state.dart';
import 'package:assignment4/repository/transaction_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment4/models/transaction_model.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository repository;

  List<TransactionModel> _allTransactions = [];
  TransactionBloc(this.repository) : super(TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<AddTransaction>(_onAddTransaction);
    on<UpdateTransaction>(_onUpdateTransaction);
    on<DeleteTransaction>(_onDeleteTransaction);
    on<FilterTransactions>(_onFilterTransactions);
  }

  Future<void> _onLoadTransactions(
      LoadTransactions event,
      Emitter<TransactionState> emit,
      ) async {
    emit(TransactionLoading());

    try {
      _allTransactions = await repository.getTransactions();

      emit(
        TransactionLoaded(
          List.from(_allTransactions),
          selectedFilter: "All",
        ),
      );
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onAddTransaction(
      AddTransaction event,
      Emitter<TransactionState> emit,
      ) async {
    emit(TransactionLoading());

    try {
      await repository.insertTransaction(event.transaction);

      _allTransactions = await repository.getTransactions();

      emit(
        TransactionLoaded(
          List.from(_allTransactions),
          selectedFilter: "All",
        ),
      );
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onUpdateTransaction(
      UpdateTransaction event,
      Emitter<TransactionState> emit,
      ) async {
    emit(TransactionLoading());

    try {
      await repository.updateTransaction(event.transaction);

      _allTransactions = await repository.getTransactions();

      emit(
        TransactionLoaded(
          List.from(_allTransactions),
          selectedFilter: "All",
        ),
      );
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onDeleteTransaction(
      DeleteTransaction event,
      Emitter<TransactionState> emit,
      ) async {
    emit(TransactionLoading());

    try {
      await repository.deleteTransaction(event.id);

      _allTransactions = await repository.getTransactions();

      emit(
        TransactionLoaded(
          List.from(_allTransactions),
          selectedFilter: "All",
        ),
      );
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  void _onFilterTransactions(
      FilterTransactions event,
      Emitter<TransactionState> emit,
      ) {
    if (event.filter == "All") {
      emit(
        TransactionLoaded(
          List.from(_allTransactions),
          selectedFilter: "All",
        ),
      );
      return;
    }

    final filtered = _allTransactions.where((transaction) {
      return transaction.type == event.filter;
    }).toList();

    emit(
      TransactionLoaded(
        filtered,
        selectedFilter: event.filter,
      ),
    );
  }
}