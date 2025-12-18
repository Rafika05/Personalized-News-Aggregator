import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/article.dart';

class DBService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'articles.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE articles(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            imageUrl TEXT,
            source TEXT,
            url TEXT
          )
        ''');
      },
    );
  }

  // 🔹 SAVE ARTICLE
  Future<void> insertArticle(Article article) async {
    final db = await database;
    await db.insert(
      'articles',
      article.toMap(), // ✅ FIXED
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 🔹 GET SAVED ARTICLES
  Future<List<Article>> getArticles() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('articles');

    return List.generate(maps.length, (i) {
      return Article.fromMap(maps[i]); // ✅ FIXED
    });
  }

  // 🔹 DELETE ARTICLE
  Future<void> deleteArticle(String url) async {
    final db = await database;
    await db.delete(
      'articles',
      where: 'url = ?',
      whereArgs: [url],
    );
  }
}
