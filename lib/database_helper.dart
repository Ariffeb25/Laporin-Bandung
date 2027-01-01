import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;
  static const String _dbName = 'lapor_bandung.db';
  static const String _tableName = 'laporan';

  // Membuka database kalau belum terbukan, atau memakai yang sudah ada
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Menentukan lokasi file database di HP dan membuat tabel pertama kali
  static Future<Database> _initDatabase() async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, _dbName);

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          judul TEXT NOT NULL,
          kategori TEXT NOT NULL,
          kecamatan TEXT NOT NULL,
          status TEXT NOT NULL,
          tanggal TEXT NOT NULL,
          deskripsi TEXT
          )
        ''');
      },
    );
  }

  // Memambah Laporan Baru
  static Future<int> tambah(Map<String, Object?> data) async {
    final db = await database;
    return db.insert(_tableName, data);
  }

  static Future<List<Map<String, Object?>>> bacaSemua() async {
    final db = await database;
    return db.query(
      _tableName,
      orderBy:'id DESC'
    );
  }

 // Mengubah isi laporan berdasarkan id
 static Future<int> ubah(int id, Map<String, Object?> data) async {
    final db = await database;
    return db.update(
      _tableName,
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

// Menghapus laporan berdasarkan id
 static Future<int> hapus(int id) async {
    final db = await database;
    return db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
 }
}