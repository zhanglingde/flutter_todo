import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 全局配置管理
class Prefs extends ChangeNotifier {
  static Prefs? _instance;
  static SharedPreferences? _prefs;

  Prefs._();

  /// 初始化 Prefs
  static Future<Prefs> init() async {
    _prefs = await SharedPreferences.getInstance();
    _instance = Prefs._();
    return _instance!;
  }

  /// 获取实例
  static Prefs get instance {
    if (_instance == null) {
      throw StateError('Prefs not initialized. Call Prefs.init() first.');
    }
    return _instance!;
  }

  // ========== 当前选中的文件夹 ID ==========

  static const String _keyCurrentFolderId = 'current_folder_id';

  int? get currentFolderId {
    final value = _prefs!.getInt(_keyCurrentFolderId);
    return value;
  }

  set currentFolderId(int? value) {
    if (value == null) {
      _prefs!.remove(_keyCurrentFolderId);
    } else {
      _prefs!.setInt(_keyCurrentFolderId, value);
    }
    notifyListeners();
  }

  // ========== 主题模式 ==========

  static const String _keyThemeMode = 'theme_mode';

  ThemeMode get themeMode {
    final index = _prefs!.getInt(_keyThemeMode);
    if (index == null) return ThemeMode.system;
    return ThemeMode.values[index];
  }

  set themeMode(ThemeMode mode) {
    _prefs!.setInt(_keyThemeMode, mode.index);
    notifyListeners();
  }

  // ========== 首次启动 ==========

  static const String _keyFirstLaunch = 'first_launch';

  bool get isFirstLaunch => _prefs!.getBool(_keyFirstLaunch) ?? true;

  set isFirstLaunch(bool value) {
    _prefs!.setBool(_keyFirstLaunch, value);
  }
}
