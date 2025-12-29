import 'package:getx/models/task.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _db;
  static const int _version = 1;

  static const String _tableName = 'tasks';

  static Future<Database> initDb() async {
    if (_db != null) {
      return _db!;
    }

    String path = "${await getDatabasesPath()}tasks.db";
    _db = await openDatabase(
      path,
      version: _version,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            note TEXT,
            date TEXT,
            isCompleted INTEGER,
            startTime TEXT,
            endTime TEXT,
            remind INTEGER,
            repeat TEXT,
            color INTEGER
          )
        ''');
      },
    );

    return _db!;
  }

  static Future<int> insertTask(Task? task) async {
    final db = await initDb();
    return await db.insert(_tableName, task!.toJson());
  }

  static Future<List<Map<String, dynamic>>> query() async {
    final db = await initDb();
    return db.query(_tableName);
  }

  static Future<int> delete(Task task) async {
    final db = await initDb();
    return await db.delete(_tableName, where: 'id = ?', whereArgs: [task.id]);
  }

  static Future<int> updateTask(Task task) async {
    final db = await initDb();
    return await db.update(
      _tableName,
      task.toJson(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  static Future<int> markTaskCompleted(int id) async {
    final db = await initDb();
    return await db.rawUpdate(
      '''
      UPDATE $_tableName
      SET isCompleted = ?
      WHERE id = ?
    ''',
      [1, id],
    );
  }
}
