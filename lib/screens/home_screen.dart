import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/models/folder.dart';
import 'package:todo/providers/folder_provider.dart';
import 'package:todo/providers/task_provider.dart';
import 'package:todo/screens/task_edit_screen.dart';
import 'package:todo/screens/task_list_screen.dart';

/// 主界面 - 响应式导航
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final TextEditingController _folderNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await context.read<FolderProvider>().loadFolders();
    await context.read<TaskProvider>().loadTasks();
  }

  @override
  void dispose() {
    _folderNameController.dispose();
    super.dispose();
  }

  void _onFolderSelected(int index, Folder? folder) {
    setState(() {
      _selectedIndex = index;
    });
    context.read<FolderProvider>().selectFolder(folder);
    context.read<TaskProvider>().filterByFolder(folder?.id);
  }

  void _showAddFolderDialog() {
    _folderNameController.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('新建文件夹'),
        content: TextField(
          controller: _folderNameController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: '输入文件夹名称',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () async {
              final name = _folderNameController.text.trim();
              if (name.isNotEmpty) {
                Navigator.pop(ctx);
                await context.read<FolderProvider>().createFolder(name);
              }
            },
            child: const Text('创建'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final folderProvider = context.watch<FolderProvider>();
    final folders = folderProvider.folders;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // 600dp 为分界点
          final isWide = constraints.maxWidth >= 600;

          if (isWide) {
            // 宽屏：NavigationRail + 内容
            return Row(
              children: [
                // 左侧导航栏
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    if (index == folders.length) {
                      // 添加文件夹按钮
                      _showAddFolderDialog();
                    } else {
                      _onFolderSelected(index, folders[index]);
                    }
                  },
                  labelType: NavigationRailLabelType.all,
                  leading: Column(
                    children: [
                      const SizedBox(height: 8),
                      Text(
                        '待办',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  destinations: [
                    ...folders.map((folder) => NavigationRailDestination(
                          icon: Icon(_getFolderIcon(folder.icon)),
                          label: Text(folder.name),
                        )),
                    const NavigationRailDestination(
                      icon: Icon(Icons.add),
                      label: Text('添加'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                // 右侧内容
                Expanded(
                  child: _buildContent(),
                ),
              ],
            );
          } else {
            // 窄屏：底部导航 + 内容
            return Scaffold(
              body: _buildContent(),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex >= folders.length ? 0 : _selectedIndex,
                onDestinationSelected: (index) {
                  if (index < folders.length) {
                    _onFolderSelected(index, folders[index]);
                  }
                },
                destinations: folders
                    .take(4)
                    .map((folder) => NavigationDestination(
                          icon: Icon(_getFolderIcon(folder.icon)),
                          label: folder.name,
                        ))
                    .toList(),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: _showAddFolderDialog,
                child: const Icon(Icons.create_new_folder),
              ),
            );
          }
        },
      ),
      floatingActionButton: LayoutBuilder(
        builder: (context, constraints) {
          // 宽屏时 FAB 显示在内容区域
          if (constraints.maxWidth >= 600) {
            return const SizedBox.shrink();
          }
          return FloatingActionButton(
            onPressed: () => _navigateToTaskEdit(context),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    final folderProvider = context.watch<FolderProvider>();
    final selectedFolder = folderProvider.selectedFolder;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedFolder?.name ?? '所有任务'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToTaskEdit(context),
          ),
        ],
      ),
      body: TaskListScreen(folderId: selectedFolder?.id),
    );
  }

  void _navigateToTaskEdit(BuildContext context) {
    final folderProvider = context.read<FolderProvider>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskEditScreen(
          folderId: folderProvider.selectedFolder?.id,
        ),
      ),
    );
  }

  IconData _getFolderIcon(String iconName) {
    switch (iconName) {
      case 'inbox':
        return Icons.inbox;
      case 'work':
        return Icons.work;
      case 'home':
        return Icons.home;
      case 'shopping':
        return Icons.shopping_bag;
      case 'star':
        return Icons.star;
      default:
        return Icons.folder;
    }
  }
}
