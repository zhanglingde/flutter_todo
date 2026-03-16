import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/dao/database.dart';
import 'package:todo/providers/folder_provider.dart';
import 'package:todo/providers/prefs.dart';
import 'package:todo/providers/task_provider.dart';
import 'package:todo/screens/home_screen.dart';

void main() async {
  // 确保 WidgetsBinding 初始化
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化 Prefs
  await Prefs.init();

  // 初始化数据库工厂（支持 Windows 平台）
  DBHelper.initDatabaseFactory();

  // 初始化数据库
  await DBHelper().database;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FolderProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: MaterialApp(
        title: '待办',
        debugShowCheckedModeBanner: false,
        theme: _buildLightTheme(),
        home: const HomeScreen(),
      ),
    );
  }

  /// 构建极简风格主题
  ThemeData _buildLightTheme() {
    final base = ThemeData.light(useMaterial3: true);

    // 极简配色：使用柔和的蓝灰色调
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5C6BC0), // 柔和的蓝紫色
      brightness: Brightness.light,
    );

    return base.copyWith(
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
