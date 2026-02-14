import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/locations.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'addresses.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE addresses(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          address TEXT,
          lat REAL,
          lng REAL,
          created_at TEXT
        )
        ''');
      },
    );
  }

  Future<int> insertAddress(AddressModel address) async {
    final db = await database;
    return await db.insert('addresses', address.toMap());
  }

  Future<List<AddressModel>> getAddresses() async {
    final db = await database;

    final List<Map<String, dynamic>> maps = await db.query('addresses');

    return List.generate(maps.length, (i) {
      return AddressModel.fromMap(maps[i]);
    });
  }
}
