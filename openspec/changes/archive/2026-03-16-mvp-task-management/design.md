# Design: MVP Task Management

## Context

这是一个全新的 Flutter 项目，当前仅有默认模板代码。目标是构建一款极简美学的个人待办应用，对标 Things 3 的设计语言：大量留白、克制用色、高级质感。

**技术约束**（来自 CLAUDE.md）：
- 状态管理：Provider 模式
- 数据库：SQLite（sqflite + sqflite_common_ffi）
- 配置存储：SharedPreferences
- 响应式导航：宽屏 NavigationRail，窄屏 BottomNavigationBar
- 初始化序列：WidgetsBinding → Prefs → DBHelper → runApp

**目标平台**：Android + Windows

## Goals / Non-Goals

**Goals:**
- 实现任务 CRUD 核心功能
- 实现任务完成状态切换
- 实现文件夹分组与筛选
- 建立清晰的分层架构（Model → DAO → Provider → UI）
- 响应式布局适配手机和桌面

**Non-Goals:**
- 任务属性（截止日期、优先级、提醒）→ 属于 `mvp-task-attributes` 变更
- 习惯打卡、数据导出 → 属于 V2 迭代
- 日历视图、子任务、番茄钟 → 属于未来规划
- 云同步、账号体系 → 永不支持

## Decisions

### 1. 数据库设计

**决策**：采用单数据库文件，任务表关联文件夹表

```
folders 表：
- id (INTEGER PRIMARY KEY)
- name (TEXT NOT NULL)
- icon (TEXT) - 图标名称
- sort_order (INTEGER)
- created_at (INTEGER)

tasks 表：
- id (INTEGER PRIMARY KEY)
- title (TEXT NOT NULL)
- note (TEXT) - 备注
- is_completed (INTEGER DEFAULT 0)
- folder_id (INTEGER) - 外键关联 folders
- created_at (INTEGER)
- updated_at (INTEGER)
```

**理由**：
- 简单的外键关联满足 MVP 需求
- 使用 INTEGER 存储时间戳便于排序和跨平台
- 预留 note 字段为未来扩展

### 2. 状态管理架构

**决策**：Provider + ChangeNotifier 模式

```
lib/
├── models/
│   ├── task.dart
│   └── folder.dart
├── dao/
│   ├── database.dart          # DBHelper 单例
│   ├── task_dao.dart
│   └── folder_dao.dart
├── providers/
│   ├── task_provider.dart     # 任务状态管理
│   └── folder_provider.dart   # 文件夹状态管理
├── screens/
│   ├── home_screen.dart       # 主界面（响应式导航）
│   ├── task_list_screen.dart  # 任务列表
│   └── task_edit_screen.dart  # 任务编辑
├── widgets/
│   ├── task_tile.dart         # 任务列表项
│   └── folder_tile.dart       # 文件夹列表项
└── main.dart
```

**理由**：
- 符合 CLAUDE.md 规定的 Provider 模式
- DAO 层隔离数据库操作，便于测试和维护
- Provider 层负责业务逻辑和状态通知

### 3. 响应式导航策略

**决策**：使用 LayoutBuilder 判断宽度，600dp 为分界点

- **窄屏 (< 600dp)**：BottomNavigationBar，底部 3-4 个入口
- **宽屏 (≥ 600dp)**：NavigationRail，左侧导航

**理由**：
- 600dp 是 Material Design 推荐的分界点
- 手机竖屏使用底部导航，平板/桌面使用侧边导航
- 单一 HomeScreen 管理导航状态

### 4. UI 设计风格

**决策**：极简风格，遵循产品设计一页纸

- 单一主题（专注打磨）
- 大量留白，克制用色
- 流畅动效，优雅反馈
- 任务完成使用划线效果 + 淡色

**理由**：
- 对标 Things 3 的设计语言
- "功能做加法，界面做减法"

## Risks / Trade-offs

### Risk 1: 数据库迁移复杂度
**风险**：未来版本添加任务属性时需要数据库迁移
**缓解**：
- 在 database.dart 预留版本号机制
- 使用 onUpgrade 处理版本升级
- MVP 阶段版本号从 1 开始

### Risk 2: Windows 平台 SQLite 兼容性
**风险**：sqflite 在 Windows 上需要 FFI 支持
**缓解**：
- 使用 sqflite_common_ffi 包
- 在 main.dart 中根据平台初始化数据库工厂

### Risk 3: Provider 性能
**风险**：任务数量大时可能影响性能
**缓解**：
- MVP 阶段预期任务量不大
- 使用 select 过滤不必要的重建
- 未来可考虑分页加载

## Migration Plan

N/A - 全新项目，无需迁移

## Open Questions

1. **默认文件夹**：是否需要创建"收件箱"作为默认文件夹？
   - 建议：是，新建任务默认放入收件箱

2. **任务排序**：默认按创建时间倒序还是手动排序？
   - 建议：MVP 按创建时间倒序，未来支持拖拽排序

3. **删除确认**：删除任务/文件夹是否需要确认对话框？
   - 建议：任务直接删除，文件夹需确认（因为影响多个任务）
