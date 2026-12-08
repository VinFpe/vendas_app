import 'package:uuid/uuid.dart';

class CategoryModel {
  final String id;
  final String name;

  CategoryModel({
    String? id,
    required this.name,
  }) : id = id ?? const Uuid().v4();

  CategoryModel copyWith({
    String? id,
    String? name,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}

CategoryModel categoryFromMap(Map<String, Object?> map) {
  return CategoryModel(
    id: map['id'] as String,
    name: map['name'] as String,
  );
}

Map<String, Object?> categoryToMap(CategoryModel category) {
  return {
    'id': category.id,
    'name': category.name,
  };
}
