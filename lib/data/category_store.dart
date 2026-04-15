import 'package:flutter/foundation.dart' hide Category;
import 'package:to_do/models/category.dart';

abstract class CategoryStore {
  Future<void> initializeDefaultCategories();

  List<Category> getAllCategories();

  Future<void> addCategory({required Category category});

  Future<void> updateCategory({required Category category});

  Future<void> deleteCategory({required String id});

  void addListener(VoidCallback listener);

  void removeListener(VoidCallback listener);
}
