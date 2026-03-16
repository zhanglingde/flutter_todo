import 'package:flutter/foundation.dart';
import 'package:todo/models/folder.dart';
import 'package:todo/dao/folder_dao.dart';

/// 文件夹状态管理
class FolderProvider extends ChangeNotifier {
  final FolderDao _folderDao = FolderDao();

  List<Folder> _folders = [];
  Folder? _selectedFolder;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Folder> get folders => _folders;
  Folder? get selectedFolder => _selectedFolder;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// 加载所有文件夹
  Future<void> loadFolders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _folders = await _folderDao.getAll();

      // 如果没有选中的文件夹，默认选中收件箱
      if (_selectedFolder == null && _folders.isNotEmpty) {
        _selectedFolder = _folders.firstWhere(
          (f) => f.id == 1,
          orElse: () => _folders.first,
        );
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 选择文件夹
  void selectFolder(Folder? folder) {
    _selectedFolder = folder;
    notifyListeners();
  }

  /// 根据 ID 选择文件夹
  void selectFolderById(int? id) {
    if (id == null) {
      _selectedFolder = null;
    } else {
      _selectedFolder = _folders.firstWhere(
        (f) => f.id == id,
        orElse: () => _folders.first,
      );
    }
    notifyListeners();
  }

  /// 创建文件夹
  Future<Folder?> createFolder(String name, {String icon = 'folder'}) async {
    try {
      final folder = Folder(
        name: name,
        icon: icon,
        sortOrder: _folders.length,
      );
      final id = await _folderDao.insert(folder);
      final newFolder = folder.copyWith(id: id);
      _folders.add(newFolder);
      notifyListeners();
      return newFolder;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// 更新文件夹
  Future<bool> updateFolder(Folder folder) async {
    try {
      await _folderDao.update(folder);
      final index = _folders.indexWhere((f) => f.id == folder.id);
      if (index != -1) {
        _folders[index] = folder;
        if (_selectedFolder?.id == folder.id) {
          _selectedFolder = folder;
        }
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 删除文件夹
  Future<bool> deleteFolder(int id) async {
    // 不允许删除收件箱
    if (id == 1) {
      _error = '收件箱不能删除';
      notifyListeners();
      return false;
    }

    try {
      await _folderDao.delete(id);
      _folders.removeWhere((f) => f.id == id);

      // 如果删除的是当前选中的文件夹，切换到收件箱
      if (_selectedFolder?.id == id) {
        _selectedFolder = _folders.firstWhere(
          (f) => f.id == 1,
          orElse: () => _folders.first,
        );
      }

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 获取文件夹任务数量
  Future<int> getTaskCount(int folderId) async {
    return await _folderDao.getTaskCount(folderId);
  }

  /// 清除错误
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
