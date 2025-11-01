import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'textiles.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE textiles(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          code TEXT NOT NULL UNIQUE,
          name TEXT NOT NULL,
          type TEXT,
          color TEXT,
          width REAL,
          weight REAL,
          supplier TEXT,
          notes TEXT
        )
        ''');
      },
    );
  }

  Future<int> insertTextile(Map<String, dynamic> data) async {
    final database = await db;
    return await database.insert('textiles', data);
  }

  Future<List<Map<String, dynamic>>> getAllTextiles() async {
    final database = await db;
    return await database.query('textiles', orderBy: 'id DESC');
  }

  Future<int> updateTextile(int id, Map<String, dynamic> data) async {
    final database = await db;
    return await database.update('textiles', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteTextile(int id) async {
    final database = await db;
    return await database.delete('textiles', where: 'id = ?', whereArgs: [id]);
  }
}
