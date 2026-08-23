import 'package:app_endroit/modele/endroit.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'app_endroit.db');
    await deleteDatabase(path);

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE endroits (
            id TEXT PRIMARY KEY,
            nom TEXT NOT NULL,
            image TEXT NOT NULL,
            latitude REAL,
            longitude REAL,
            adresse TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> insererEndroit(Endroit endroit) async {
    final db = await database;
    await db.insert(
      'endroits',
      endroit.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Endroit>> recupererEndroits() async {
    final db = await database;
    final maps = await db.query('endroits', orderBy: 'rowid DESC');
    return maps.map(Endroit.fromMap).toList();
  }

  Future<void> supprimerEndroit(String id) async {
    final db = await database;
    await db.delete('endroits', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> fermer() async {
    final db = _database;
    if (db != null && db.isOpen) {
      await db.close();
      _database = null;
    }
  }
}
