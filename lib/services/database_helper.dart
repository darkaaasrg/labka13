// lib/services/database_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart'; // ВАЖЛИВО: Правильний відносний імпорт

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'notes_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    // Створення таблиці notes
    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT NOT NULL,
        creationDate INTEGER NOT NULL
      )
    ''');
  }

  // --- C - CREATE (Створення/Збереження) ---
  Future<Note> insertNote(Note note) async {
    final db = await database;
    final id = await db.insert('notes', note.toMap());
    return Note(
      id: id,
      text: note.text,
      creationDate: note.creationDate,
    );
  }

  // --- R - READ (Отримання) ---
  Future<List<Note>> getNotes() async {
    final db = await database;

    // Сортування по 'creationDate' DESC для LIFO (остання нотатка зверху)
    final List<Map<String, dynamic>> maps = await db.query(
      'notes',
      orderBy: 'creationDate DESC',
    );

    return List.generate(maps.length, (i) {
      return Note.fromMap(maps[i]);
    });
  }

  // --- D - DELETE (Видалення) ---
  Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}