import 'dart:convert';

/// 任务数据模型
class Task {
  final int? id;
  final String title;
  final String? note;
  final bool isCompleted;
  final int? folderId;
  final int createdAt;
  final int updatedAt;

  Task({
    this.id,
    required this.title,
    this.note,
    this.isCompleted = false,
    this.folderId,
    int? createdAt,
    int? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now().millisecondsSinceEpoch,
        updatedAt = updatedAt ?? DateTime.now().millisecondsSinceEpoch;

  /// 从 Map 创建
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      note: map['note'] as String?,
      isCompleted: (map['is_completed'] as int?) == 1,
      folderId: map['folder_id'] as int?,
      createdAt: map['created_at'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      updatedAt: map['updated_at'] as int? ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// 转换为 Map
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'note': note,
      'is_completed': isCompleted ? 1 : 0,
      'folder_id': folderId,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  /// 从 JSON 字符串创建
  factory Task.fromJson(String source) =>
      Task.fromMap(json.decode(source) as Map<String, dynamic>);

  /// 转换为 JSON 字符串
  String toJson() => json.encode(toMap());

  /// 复制并修改
  Task copyWith({
    int? id,
    String? title,
    String? note,
    bool? isCompleted,
    int? folderId,
    int? createdAt,
    int? updatedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      isCompleted: isCompleted ?? this.isCompleted,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Task(id: $id, title: $title, note: $note, isCompleted: $isCompleted, folderId: $folderId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.note == note &&
        other.isCompleted == isCompleted &&
        other.folderId == folderId &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        note.hashCode ^
        isCompleted.hashCode ^
        folderId.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
