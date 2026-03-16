# CLAUDE.md - Namer App (Flutter)

## 核心命令
- **运行**: `flutter run` (支持 `-d windows`, `-d chrome`)
- **测试**: `flutter test`
- **代码检查**: `flutter analyze`
- **格式化**: `dart format .`
- **依赖管理**: `flutter pub get`
- **构建**: `flutter build <apk|windows|web>`

## 技术栈与架构
- **状态管理**: 统一使用 `Provider` 模式。
    - `Prefs`: 全局设置（主题/语言）。
- **持久化**:
    - **数据库**: SQLite (使用 `sqflite` + `sqflite_common_ffi` 实现跨平台)。
    - **配置**: `SharedPreferences`。
- **UI 规范**:
    - 响应式导航：宽屏 `NavigationRail`，窄屏 `BottomNavigationBar`。

## 代码规范
- **状态更新**: 在 Provider 中修改数据后必须调用 `notifyListeners()`。
- **命名习惯**: 类名使用 `PascalCase`，文件名使用 `snake_case`，变量使用 `camelCase`。
- **异步处理**: 数据库 DAO 操作必须使用 `async/await`，并在 Provider 层进行错误拦截。
- **初始化**: 必须遵循 `main.dart` 中的序列：`WidgetsBinding` -> `Prefs` -> `DBHelper` -> `runApp`。

## 协作要求
- **语言**: 所有解释、注释及交互请使用 **中文（简体）**。
- **安全性**: 修改数据库结构时需注意 `lib/dao/database.dart` 中的版本号。