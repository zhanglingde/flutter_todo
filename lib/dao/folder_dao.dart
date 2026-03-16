import 'package:sqflite/sqflite.dart';
import 'package:todo/models/folder.dart';
import 'database.dart';

/// 文件夹数据访问对象
class FolderDao {
  final DBHelper _dbHelper = DBHelper();

  /// 获取所有文件夹
  Future<List<Folder>> getAll() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBHelper.tableFolders,
      orderBy: 'sort_order ASC, created_at ASC',
    );
    return maps.map((map) => Folder.fromMap(map)).toList();
  }

  /// 根据 ID 获取文件夹
  Future<Folder?> getById(int id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBHelper.tableFolders,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Folder.fromMap(maps.first);
  }

  /// 获取收件箱文件夹
  Future<Folder?> getInbox() async {
    return await getById(1);
  }

  /// 插入文件夹
  Future<int> insert(Folder folder) async {
    final db = await _dbHelper.database;
    return await db.insert(
      DBHelper.tableFolders,
      folder.toMap(),
    );
  }

  /// 更新文件夹
  Future<int> update(Folder folder) async {
    if (folder.id == null) return 0;
    final db = await _dbHelper.database;
    return await db.update(
      DBHelper.tableFolders,
      folder.toMap(),
      where: 'id = ?',
      whereArgs: [folder.id],
    );
  }

  /// 删除文件夹
  Future<int> delete(int id) async {
    // 不允许删除收件箱
    if (id == 1) return 0;
    final db = await _dbHelper.database;
    return await db.delete(
      DBHelper.tableFolders,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 获取文件夹下的任务数量
  Future<int> getTaskCount(int folderId) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${DBHelper.tableTasks} WHERE folder_id = ?',
      [folderId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
