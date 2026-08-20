import 'package:assignment4/models/transaction_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const String _databaseName = "fintech.db";

  static DatabaseHelper? _instance;

  Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    _instance ??= DatabaseHelper._internal();
    return _instance!;
  }

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(
      Database db,
      int version,
      ) async {
    await db.execute('''
      CREATE TABLE transactions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        type TEXT NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertTransaction(
      TransactionModel transaction,
      ) async {
    final db = await database;

    return await db.insert(
      "transactions",
      transaction.toMap(),
    );
  }

  Future<List<TransactionModel>> getTransactions() async {
    final db = await database;

    final List<Map<String, dynamic>> maps =
    await db.query("transactions");

    return maps
        .map(
          (map) => TransactionModel.fromMap(map),
    )
        .toList();
  }

  Future<int> updateTransaction(
      TransactionModel transaction,
      ) async {
    final db = await database;

    return await db.update(
      "transactions",
      transaction.toMap(),
      where: "id=?",
      whereArgs: [transaction.id],
    );
  }

  Future<int> deleteTransaction(
      int id,
      ) async {
    final db = await database;

    return await db.delete(
      "transactions",
      where: "id=?",
      whereArgs: [id],
    );
  }
}