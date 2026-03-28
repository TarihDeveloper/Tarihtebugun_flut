import 'package:sqflite/sqflite.dart';
import '../../models/dogum.dart';
import '../../models/olay.dart';
import '../../models/olum.dart';
import '../database/database_helper.dart';

class TarihRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  Future<List<Olay>> getOlaylarByTarih(int gun, int ay) async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'olaylar',
      where: 'gun = ? AND ay = ?',
      whereArgs: [gun, ay],
    );

    return maps.map((map) => Olay.fromMap(map)).toList();
  }

  Future<List<Dogum>> getDogumlarByTarih(int gun, int ay) async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'dogumlar',
      where: 'gun = ? AND ay = ?',
      whereArgs: [gun, ay],
    );

    return maps.map((map) => Dogum.fromMap(map)).toList();
  }

  Future<List<Olum>> getOlumlerByTarih(int gun, int ay) async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'olumler',
      where: 'gun = ? AND ay = ?',
      whereArgs: [gun, ay],
    );

    return maps.map((map) => Olum.fromMap(map)).toList();
  }
}