import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static final DatabaseService _databaseService = DatabaseService._internal();
  factory DatabaseService() => _databaseService;
  DatabaseService._internal();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    // Initialize the DB first time it is accessed
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    // Set the path to the database. Note: Using the `join` function from the
    // `path` package is best practice to ensure the path is correctly
    // constructed for each platform.
    final path = join(databasePath, 'kc_db.db');

    // Set the version. This executes the onCreate function and provides a
    // path to perform database upgrades and downgrades.
    return await openDatabase(
      path,
      onCreate: _onCreate,
      version: 1,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
    );
  }

  // When the database is first created, create tables
  Future<void> _onCreate(Database db, int version) async {
    // Run the CREATE {customers} TABLE statement on the database.
    await db.execute('''
      CREATE TABLE customers(
        id INTEGER PRIMARY KEY, 
        first_name TEXT, 
        middle_name TEXT, 
        last_name TEXT, 
        contact_number TEXT, 
        address TEXT,
        create_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        update_date DATETIME
      ) 
    ''');
    // Run the CREATE {orders} TABLE statement on the database.
    await db.execute('''
      CREATE TABLE orders(
        id INTEGER PRIMARY KEY, 
        customer_id INTEGER, 
        order_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
        total_amount REAL, 
        status TEXT, 
        create_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        update_date DATETIME,
        FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE)
    ''');
    // Run the CREATe {food_category}
    await db.execute('''
      CREATE TABLE food_categories(
        id INTEGER PRIMARY KEY,
        name TEXT,
        description TEXT,
        create_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        update_date DATETIME
      ) 
    ''');
    // Run the CREATE {foods}
    await db.execute('''
      CREATE TABLE foods(
        id INTEGER PRIMARY KEY,
        name TEXT,
        description TEXT,
        category_id INTEGER,
        price REAL,
        create_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        update_date DATETIME,
        FOREIGN KEY (category_id) REFERENCES food_categories(id) ON DELETE CASCADE
      )
    ''');
    // Run the CREATE {order_items}
    await db.execute('''
      CREATE TABLE order_items(
        id INTEGER PRIMARY KEY, 
        order_id INTEGER,
        food_id INTEGER,
        quantity INTEGER,
        price REAL
        create_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        update_date DATETIME,
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
        FOREIGN KEY (food_id) REFERENCES foods(id) ON DELETE CASCADE
      )
    ''');
  }
}
