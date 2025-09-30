import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBProvider {
  static Database? _db;
  static const String _dbName = 'doko_focus_mode.db';
  static const int _dbVersion = 3;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE focus_timer (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE,
        focus_time INTEGER NOT NULL,
        break_time INTEGER NOT NULL,
        section INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  static Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 3) {
      final tablesToDrop = [
        'notification',
        'focus_timer',
        'task',
        'task_group'
      ];

      for (final tableName in tablesToDrop) {
        await db.execute('DROP TABLE IF EXISTS $tableName;');
      }

      await _onCreate(db, newVersion);
    }
  }
}