import 'dart:convert';

/// 文件夹/分类数据模型
class Folder {
  final int? id;
  final String name;
  final String icon;
  final int sortOrder;
  final int createdAt;

  Folder({
    this.id,
    required this.name,
    this.icon = 'folder',
    this.sortOrder = 0,
    int? createdAt,
  }) : createdAt = createdAt ?? DateTime.now().millisecondsSinceEpoch;

  /// 是否为收件箱（不可删除）
  bool get isInbox => id == 1;

  /// 从 Map 创建
  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int?,
      name: map['name'] as String,
      icon: map['icon'] as String? ?? 'folder',
      sortOrder: map['sort_order'] as int? ?? 0,
      createdAt: map['created_at'] as int? ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// 转换为 Map
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'icon': icon,
      'sort_order': sortOrder,
      'created_at': createdAt,
    };
  }

  /// 从 JSON 字符串创建
  factory Folder.fromJson(String source) =>
      Folder.fromMap(json.decode(source) as Map<String, dynamic>);

  /// 转换为 JSON 字符串
  String toJson() => json.encode(toMap());

  /// 复制并修改
  Folder copyWith({
    int? id,
    String? name,
    String? icon,
    int? sortOrder,
    int? createdAt,
  }) {
    return Folder(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Folder(id: $id, name: $name, icon: $icon, sortOrder: $sortOrder, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Folder &&
        other.id == id &&
        other.name == name &&
        other.icon == icon &&
        other.sortOrder == sortOrder &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        icon.hashCode ^
        sortOrder.hashCode ^
        createdAt.hashCode;
  }
}
