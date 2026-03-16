import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

/// 数据库帮助类 - 单例模式
class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  /// 数据库名称
  static const String _databaseName = 'todo_app.db';

  /// 数据库版本
  static const int _databaseVersion = 1;

  /// 表名
  static const String tableFolders = 'folders';
  static const String tableTasks = 'tasks';

  /// 初始化数据库工厂（支持 Windows 平台）
  static void initDatabaseFactory() {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
  }

  /// 获取数据库实例
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// 初始化数据库
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// 创建表
  Future<void> _onCreate(Database db, int version) async {
    // 创建 folders 表
    await db.execute('''
      CREATE TABLE $tableFolders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        icon TEXT DEFAULT 'folder',
        sort_order INTEGER DEFAULT 0,
        created_at INTEGER NOT NULL
      )
    ''');

    // 创建 tasks 表
    await db.execute('''
      CREATE TABLE $tableTasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        note TEXT,
        is_completed INTEGER DEFAULT 0,
        folder_id INTEGER,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        FOREIGN KEY (folder_id) REFERENCES $tableFolders (id) ON DELETE CASCADE
      )
    ''');

    // 创建默认收件箱
    await db.insert(tableFolders, {
      'name': '收件箱',
      'icon': 'inbox',
      'sort_order': 0,
      'created_at': DateTime.now().millisecondsSinceEpoch,
    });
  }

  /// 数据库升级
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // 未来版本升级逻辑
    // if (oldVersion < 2) {
    //   await db.execute('ALTER TABLE $tableTasks ADD COLUMN priority INTEGER DEFAULT 0');
    // }
  }

  /// 关闭数据库
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

  /// 清空所有数据（用于测试）
  Future<void> clearAll() async {
    final db = await database;
    await db.delete(tableTasks);
    await db.delete(tableFolders);
  }
}
