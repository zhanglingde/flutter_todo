import 'package:flutter/foundation.dart';
import 'package:todo/models/task.dart';
import 'package:todo/dao/task_dao.dart';

/// 任务状态管理
class TaskProvider extends ChangeNotifier {
  final TaskDao _taskDao = TaskDao();

  List<Task> _tasks = [];
  List<Task> _filteredTasks = [];
  int? _currentFolderId;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Task> get tasks => _tasks;
  List<Task> get filteredTasks => _filteredTasks;
  int? get currentFolderId => _currentFolderId;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// 加载所有任务
  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _taskDao.getAll();
      _applyFilter();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 按文件夹筛选任务
  void filterByFolder(int? folderId) {
    _currentFolderId = folderId;
    _applyFilter();
    notifyListeners();
  }

  /// 应用筛选
  void _applyFilter() {
    if (_currentFolderId == null) {
      // 显示所有任务
      _filteredTasks = List.from(_tasks);
    } else {
      // 按文件夹筛选
      _filteredTasks = _tasks.where((t) => t.folderId == _currentFolderId).toList();
    }
  }

  /// 创建任务
  Future<Task?> createTask({
    required String title,
    String? note,
    int? folderId,
  }) async {
    try {
      final task = Task(
        title: title,
        note: note,
        folderId: folderId ?? _currentFolderId,
      );
      final id = await _taskDao.insert(task);
      final newTask = task.copyWith(id: id);
      _tasks.insert(0, newTask);
      _applyFilter();
      notifyListeners();
      return newTask;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// 更新任务
  Future<bool> updateTask(Task task) async {
    try {
      await _taskDao.update(task);
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
        _applyFilter();
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 删除任务
  Future<bool> deleteTask(int id) async {
    try {
      await _taskDao.delete(id);
      _tasks.removeWhere((t) => t.id == id);
      _applyFilter();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 切换任务完成状态
  Future<bool> toggleTaskCompletion(Task task) async {
    try {
      final newStatus = !task.isCompleted;
      await _taskDao.toggleCompletion(task.id!, newStatus);

      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task.copyWith(
          isCompleted: newStatus,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
        );
        _applyFilter();
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 移动任务到其他文件夹
  Future<bool> moveTaskToFolder(Task task, int? folderId) async {
    try {
      final updatedTask = task.copyWith(folderId: folderId);
      await _taskDao.update(updatedTask);

      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = updatedTask;
        _applyFilter();
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 搜索任务
  Future<List<Task>> searchTasks(String keyword) async {
    if (keyword.isEmpty) {
      return _filteredTasks;
    }
    return await _taskDao.search(keyword);
  }

  /// 清除错误
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
