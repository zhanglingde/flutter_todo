# Proposal: MVP Task Management

## Why

用户需要一个极简美学的个人待办应用来管理日常任务。当前项目是空白 Flutter 模板，需要从零构建核心任务管理功能，作为 MVP 版本的基础，让用户能够创建、组织和追踪待办事项。

## What Changes

从空白模板构建完整的任务管理系统：

- 新增任务数据模型（Task Model）
- 新增文件夹/分类数据模型（Folder Model）
- 新增 SQLite 数据库结构及 DAO 层
- 新增任务列表展示界面
- 新增任务创建/编辑界面
- 新增任务完成状态切换
- 新增文件夹分组与筛选功能
- 新增任务删除功能
- 新增响应式导航（宽屏 NavigationRail，窄屏 BottomNavigationBar）

## Capabilities

### New Capabilities

- `task-crud`: 任务增删改查核心功能，包括创建、编辑、删除、查看任务
- `task-completion`: 任务完成状态管理，支持标记完成/未完成
- `folder-management`: 文件夹/分类管理，支持创建、编辑、删除文件夹，以及任务分组

### Modified Capabilities

无（全新项目）

## Impact

### 代码结构
- `lib/models/` - 新增 Task、Folder 数据模型
- `lib/dao/` - 新增数据库帮助类和 DAO
- `lib/providers/` - 新增 TaskProvider、FolderProvider
- `lib/screens/` - 新增任务列表、任务编辑、文件夹管理等界面
- `lib/widgets/` - 新增任务卡片、文件夹列表等组件
- `lib/main.dart` - 重构为响应式导航架构

### 依赖
- `sqflite` - SQLite 数据库
- `sqflite_common_ffi` - Windows 平台支持
- `provider` - 状态管理
- `shared_preferences` - 配置存储

### 平台
- Android
- Windows
