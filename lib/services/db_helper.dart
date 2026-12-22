import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/gear_model.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;

  DbHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('lensaku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE gears (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        condition TEXT NOT NULL,
        status TEXT NOT NULL,
        borrower TEXT NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  // CREATE - Tambah data
  Future<int> insertGear(GearModel gear) async {
    final db = await instance.database;
    return await db.insert('gears', gear.toMap());
  }

  // READ - Ambil semua data
  Future<List<GearModel>> getAllGears() async {
    final db = await instance.database;
    final result = await db.query('gears', orderBy: 'id DESC');
    return result.map((json) => GearModel.fromMap(json)).toList();
  }

  // UPDATE - Ubah data
  Future<int> updateGear(GearModel gear) async {
    final db = await instance.database;
    return await db.update(
      'gears',
      gear.toMap(),
      where: 'id = ?',
      whereArgs: [gear.id],
    );
  }

  // DELETE - Hapus data
  Future<int> deleteGear(int id) async {
    final db = await instance.database;
    return await db.delete(
      'gears',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
