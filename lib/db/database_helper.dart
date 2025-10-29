import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'toko_donut.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE,
        password TEXT,
        role TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        price REAL,
        image TEXT
      )
    ''');

    print("Tabel users dan products berhasil dibuat!");
  }

  // =================== USERS ===================
  Future<int> registerUser(String email, String password, String role) async {
    final db = await database;
    return await db.insert('users', {
      'email': email.trim(),
      'password': password.trim(),
      'role': role.trim(),
    });
  }

  Future<UserModel?> loginUser(String email, String password) async {
    final db = await database;
    List<Map<String, dynamic>> res = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), password.trim()],
    );
    if (res.isNotEmpty) return UserModel.fromMap(res.first);
    return null;
  }

  // =================== PRODUCTS ===================
  Future<int> addProduct(String name, double price, String image) async {
    final db = await database;
    return await db.insert('products', {
      'name': name.trim(),
      'price': price,
      'image': image.trim(),
    });
  }

  Future<List<Map<String, dynamic>>> getAllProducts() async {
    final db = await database;
    return await db.query('products');
  }

  Future<int> updateProduct(int id, String name, double price, String image) async {
    final db = await database;
    return await db.update(
      'products',
      {'name': name, 'price': price, 'image': image},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
