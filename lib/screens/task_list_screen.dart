import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/models/task.dart';
import 'package:todo/providers/task_provider.dart';
import 'package:todo/screens/task_edit_screen.dart';
import 'package:todo/widgets/task_tile.dart';

/// 任务列表界面
class TaskListScreen extends StatelessWidget {
  final int? folderId;

  const TaskListScreen({
    super.key,
    this.folderId,
  });

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();
    final tasks = taskProvider.filteredTasks;

    if (taskProvider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (tasks.isEmpty) {
      return _buildEmptyState(context);
    }

    // 分离已完成和未完成的任务
    final uncompletedTasks = tasks.where((t) => !t.isCompleted).toList();
    final completedTasks = tasks.where((t) => t.isCompleted).toList();

    return ListView(
      children: [
        // 未完成任务
        if (uncompletedTasks.isNotEmpty) ...[
          ...uncompletedTasks.map((task) => _buildTaskItem(context, task)),
        ],
        // 已完成任务
        if (completedTasks.isNotEmpty) ...[
          if (uncompletedTasks.isNotEmpty) const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '已完成 (${completedTasks.length})',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          ...completedTasks.map((task) => _buildTaskItem(context, task)),
        ],
      ],
    );
  }

  Widget _buildTaskItem(BuildContext context, Task task) {
    return TaskTile(
      task: task,
      onTap: () => _navigateToEdit(context, task),
      onDelete: () => _deleteTask(context, task),
      onToggle: (isCompleted) => _toggleCompletion(context, task),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 80,
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            '暂无任务',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '点击右上角 + 添加新任务',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ],
      ),
    );
  }

  void _navigateToEdit(BuildContext context, Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskEditScreen(task: task),
      ),
    );
  }

  Future<void> _deleteTask(BuildContext context, Task task) async {
    await context.read<TaskProvider>().deleteTask(task.id!);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('已删除 "${task.title}"'),
          action: SnackBarAction(
            label: '撤销',
            onPressed: () {
              context.read<TaskProvider>().createTask(
                    title: task.title,
                    note: task.note,
                    folderId: task.folderId,
                  );
            },
          ),
        ),
      );
    }
  }

  Future<void> _toggleCompletion(
      BuildContext context, Task task) async {
    await context.read<TaskProvider>().toggleTaskCompletion(task);
  }
}
