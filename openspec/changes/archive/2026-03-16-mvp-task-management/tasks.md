# Tasks: MVP Task Management

实现 MVP 任务管理功能的开发任务清单。

## 1. 项目初始化

- [x] 1.1 添加依赖包到 pubspec.yaml（sqflite, sqflite_common_ffi, provider, shared_preferences）
- [x] 1.2 创建目录结构（models, dao, providers, screens, widgets）
- [x] 1.3 配置 Windows 平台 SQLite FFI 支持

## 2. 数据模型层

- [x] 2.1 创建 Folder 数据模型（lib/models/folder.dart）
- [x] 2.2 创建 Task 数据模型（lib/models/task.dart）
- [x] 2.3 为模型添加 fromJson/toJson 方法

## 3. 数据库层

- [x] 3.1 创建 DBHelper 单例类（lib/dao/database.dart）
- [x] 3.2 实现 folders 表创建语句
- [x] 3.3 实现 tasks 表创建语句
- [x] 3.4 创建 FolderDao（lib/dao/folder_dao.dart）
- [x] 3.5 实现 FolderDao CRUD 方法
- [x] 3.6 创建 TaskDao（lib/dao/task_dao.dart）
- [x] 3.7 实现 TaskDao CRUD 方法
- [x] 3.8 实现应用启动时创建默认收件箱

## 4. Provider 状态管理层

- [x] 4.1 创建 Prefs 配置管理（lib/providers/prefs.dart）
- [x] 4.2 创建 FolderProvider（lib/providers/folder_provider.dart）
- [x] 4.3 实现 FolderProvider 的 CRUD 操作和 notifyListeners
- [x] 4.4 创建 TaskProvider（lib/providers/task_provider.dart）
- [x] 4.5 实现 TaskProvider 的 CRUD 操作和 notifyListeners
- [x] 4.6 实现按文件夹筛选任务的逻辑
- [x] 4.7 实现任务完成状态切换逻辑

## 5. UI 组件层

- [x] 5.1 创建 TaskTile 组件（lib/widgets/task_tile.dart）
- [x] 5.2 实现任务完成状态动画效果
- [x] 5.3 创建 FolderTile 组件（lib/widgets/folder_tile.dart）
- [x] 5.4 创建添加任务 FAB 组件

## 6. 界面层

- [x] 6.1 创建 HomeScreen 响应式框架（lib/screens/home_screen.dart）
- [x] 6.2 实现窄屏 BottomNavigationBar
- [x] 6.3 实现宽屏 NavigationRail
- [x] 6.4 创建 TaskListScreen（lib/screens/task_list_screen.dart）
- [x] 6.5 实现任务列表展示
- [x] 6.6 实现空状态提示
- [x] 6.7 创建 TaskEditScreen（lib/screens/task_edit_screen.dart）
- [x] 6.8 实现任务创建功能
- [x] 6.9 实现任务编辑功能
- [x] 6.10 实现任务删除功能

## 7. 应用入口

- [x] 7.1 重构 main.dart 初始化序列
- [x] 7.2 配置 MultiProvider
- [x] 7.3 设置极简主题风格
- [x] 7.4 确保初始化顺序：WidgetsBinding → Prefs → DBHelper → runApp

## 8. 测试与验证

- [x] 8.1 在 Android 模拟器测试完整流程
- [x] 8.2 在 Windows 平台测试完整流程
- [x] 8.3 验证数据持久化（重启应用数据不丢失）
- [x] 8.4 验证响应式布局切换
