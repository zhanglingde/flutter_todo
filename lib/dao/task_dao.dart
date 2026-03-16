import 'package:todo/models/task.dart';
import 'database.dart';

/// 任务数据访问对象
class TaskDao {
  final DBHelper _dbHelper = DBHelper();

  /// 获取所有任务
  Future<List<Task>> getAll() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBHelper.tableTasks,
      orderBy: 'created_at DESC',
    );
    return maps.map((map) => Task.fromMap(map)).toList();
  }

  /// 根据文件夹 ID 获取任务
  Future<List<Task>> getByFolderId(int? folderId) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps;

    if (folderId == null) {
      // 获取未分类的任务
      maps = await db.query(
        DBHelper.tableTasks,
        where: 'folder_id IS NULL',
        orderBy: 'created_at DESC',
      );
    } else {
      maps = await db.query(
        DBHelper.tableTasks,
        where: 'folder_id = ?',
        whereArgs: [folderId],
        orderBy: 'created_at DESC',
      );
    }

    return maps.map((map) => Task.fromMap(map)).toList();
  }

  /// 根据 ID 获取任务
  Future<Task?> getById(int id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBHelper.tableTasks,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Task.fromMap(maps.first);
  }

  /// 插入任务
  Future<int> insert(Task task) async {
    final db = await _dbHelper.database;
    return await db.insert(
      DBHelper.tableTasks,
      task.toMap(),
    );
  }

  /// 更新任务
  Future<int> update(Task task) async {
    if (task.id == null) return 0;
    final db = await _dbHelper.database;

    // 更新时间戳
    final updatedTask = task.copyWith(updatedAt: DateTime.now().millisecondsSinceEpoch);

    return await db.update(
      DBHelper.tableTasks,
      updatedTask.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  /// 删除任务
  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      DBHelper.tableTasks,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 切换任务完成状态
  Future<int> toggleCompletion(int id, bool isCompleted) async {
    final db = await _dbHelper.database;
    return await db.update(
      DBHelper.tableTasks,
      {
        'is_completed': isCompleted ? 1 : 0,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 按文件夹删除所有任务
  Future<int> deleteByFolderId(int folderId) async {
    final db = await _dbHelper.database;
    return await db.delete(
      DBHelper.tableTasks,
      where: 'folder_id = ?',
      whereArgs: [folderId],
    );
  }

  /// 搜索任务
  Future<List<Task>> search(String keyword) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBHelper.tableTasks,
      where: 'title LIKE ? OR note LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
      orderBy: 'created_at DESC',
    );
    return maps.map((map) => Task.fromMap(map)).toList();
  }
}
