import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do/data/category_store.dart';
import 'package:to_do/models/category.dart';
import 'package:to_do/providers/category_provider.dart';

class FakeCategoryStore implements CategoryStore {
  final List<Category> _categories = <Category>[];
  final List<VoidCallback> _listeners = <VoidCallback>[];

  bool throwOnRead = false;
  bool throwOnWrite = false;

  @override
  Future<void> initializeDefaultCategories() async {
    if (_categories.isEmpty) {
      _categories.add(
        Category.create(name: 'Default', color: Colors.blue, icon: Icons.work),
      );
    }
  }

  @override
  List<Category> getAllCategories() {
    if (throwOnRead) {
      throw Exception('read failed');
    }

    return List<Category>.from(_categories);
  }

  @override
  Future<void> addCategory({required Category category}) async {
    _throwIfNeeded();
    _categories.add(category);
    _notify();
  }

  @override
  Future<void> updateCategory({required Category category}) async {
    _throwIfNeeded();

    final index = _categories.indexWhere((c) => c.id == category.id);
    if (index != -1) {
      _categories[index] = category;
    }

    _notify();
  }

  @override
  Future<void> deleteCategory({required String id}) async {
    _throwIfNeeded();
    _categories.removeWhere((c) => c.id == id);
    _notify();
  }

  @override
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  void _notify() {
    for (final listener in List<VoidCallback>.from(_listeners)) {
      listener();
    }
  }

  void _throwIfNeeded() {
    if (throwOnWrite) {
      throw Exception('write failed');
    }
  }
}

void main() {
  group('CategoryProvider Tests', () {
    test('initialize loads default categories', () async {
      final store = FakeCategoryStore();
      final provider = CategoryProvider(dataStore: store);

      await provider.initialize();

      expect(provider.isInitialized, isTrue);
      expect(provider.categories, isNotEmpty);
      expect(provider.lastError, isNull);

      provider.dispose();
    });

    test('selectCategory updates selectedCategory', () async {
      final store = FakeCategoryStore();
      final provider = CategoryProvider(dataStore: store);

      await provider.initialize();
      final category = provider.categories.first;

      provider.selectCategory(category.id);

      expect(provider.selectedCategoryId, category.id);
      expect(provider.selectedCategory?.id, category.id);

      provider.dispose();
    });

    test('deleteCategory clears selected category when deleted', () async {
      final store = FakeCategoryStore();
      final provider = CategoryProvider(dataStore: store);

      await provider.initialize();
      final category = provider.categories.first;

      provider.selectCategory(category.id);
      await provider.deleteCategory(category.id);

      expect(provider.selectedCategoryId, isNull);
      expect(provider.selectedCategory, isNull);

      provider.dispose();
    });

    test('captures write errors from store', () async {
      final store = FakeCategoryStore()..throwOnWrite = true;
      final provider = CategoryProvider(dataStore: store);

      await provider.initialize();
      await provider.addCategory(
        Category.create(name: 'Err', color: Colors.red, icon: Icons.error),
      );

      expect(provider.lastError, contains('write failed'));

      provider.dispose();
    });
  });
}
