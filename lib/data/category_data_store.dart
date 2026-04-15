import 'package:flutter/foundation.dart' hide Category;
import 'package:hive_flutter/adapters.dart';
import 'package:to_do/data/category_store.dart';
import 'package:to_do/models/category.dart';

class CategoryDataStore implements CategoryStore {
  static const boxName = 'categoriesBox';

  Box<Category> get box {
    return Hive.box<Category>(boxName);
  }

  // Remove init method as we rely on main.dart to open the box

  @override
  Future<void> addCategory({required Category category}) async {
    await box.put(category.id, category);
  }

  Category? getCategory({required String id}) {
    return box.get(id);
  }

  @override
  List<Category> getAllCategories() {
    return box.values.toList();
  }

  @override
  Future<void> deleteCategory({required String id}) async {
    await box.delete(id);
  }

  @override
  Future<void> updateCategory({required Category category}) async {
    await box.put(category.id, category);
  }

  Future<void> clearAllCategories() async {
    await box.clear();
  }

  @override
  void addListener(VoidCallback listener) {
    box.listenable().addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    box.listenable().removeListener(listener);
  }

  @override
  Future<void> initializeDefaultCategories() async {
    if (box.isEmpty) {
      for (final category in Category.defaultCategories) {
        await addCategory(category: category);
      }
    }
  }
}
