import 'package:hive/hive.dart';
part 'vault_item.g.dart';

@HiveType(typeId: 0)
class VaultItem {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String? username;
  
  @HiveField(3)
  final String? password;
  
  @HiveField(4)
  final String? notes;
  
  @HiveField(5)
  final DateTime createdAt;
  
  @HiveField(6)
  final DateTime updatedAt;
  
  @HiveField(7)
  final String? category;
  
  VaultItem({
    required this.id,
    required this.title,
    this.username,
    this.password,
    this.notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.category,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
  
  // Helper method to copy with updates
  VaultItem copyWith({
    String? id,
    String? title,
    String? username,
    String? password,
    String? notes,
    DateTime? updatedAt,
    String? category,
  }) {
    return VaultItem(
      id: id ?? this.id,
      title: title ?? this.title,
      username: username ?? this.username,
      password: password ?? this.password,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      category: category ?? this.category,
    );
  }
}