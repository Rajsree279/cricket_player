import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'player.dart';

class PlayerDatabase {
  PlayerDatabase._privateConstructor();
  static final PlayerDatabase instance = PlayerDatabase._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDB('players.db');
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

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE players (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        role TEXT NOT NULL,
        age INTEGER NOT NULL
      )
    ''');
  }

  // CREATE
  Future<int> insertPlayer(Player player) async {
    final db = await instance.database;
    return await db.insert('players', player.toMap());
  }

  // READ
  Future<List<Player>> readAllPlayers() async {
    final db = await instance.database;
    final result = await db.query('players');
    return result.map((json) => Player.fromMap(json)).toList();
  }

  // UPDATE
  Future<int> updatePlayer(Player player) async {
    final db = await instance.database;
    return await db.update(
      'players',
      player.toMap(),
      where: 'id = ?',
      whereArgs: [player.id],
    );
  }

  // DELETE
  Future<int> deletePlayer(int id) async {
    final db = await instance.database;
    return await db.delete(
      'players',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}