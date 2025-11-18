import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LikeDatabase {
  static final LikeDatabase _instance = LikeDatabase._internal();
  factory LikeDatabase() => _instance;
  LikeDatabase._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'likes.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE likes(
        id TEXT PRIMARY KEY
      )
    ''');
  }

  Future<void> insertLike(String id) async {
    final db = await database;
    await db.insert(
      'likes',
      {'id': id},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteLike(String id) async {
    final db = await database;
    await db.delete(
      'likes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<String>> getAllLikeIds() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('likes');
    return maps.map((map) => map['id'] as String).toList();
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
