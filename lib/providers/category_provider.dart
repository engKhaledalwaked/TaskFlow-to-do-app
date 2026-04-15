import 'package:flutter/foundation.dart' hide Category;
import 'package:to_do/data/category_data_store.dart';
import 'package:to_do/data/category_store.dart';
import 'package:to_do/models/category.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryStore _dataStore;

  bool _isListenerAttached = false;
  List<Category> _categories = [];
  String? _selectedCategoryId;
  bool _isInitialized = false;
  String? _lastError;

  List<Category> get categories => _categories;
  String? get selectedCategoryId => _selectedCategoryId;
  bool get isInitialized => _isInitialized;
  String? get lastError => _lastError;

  CategoryProvider({CategoryStore? dataStore})
    : _dataStore = dataStore ?? CategoryDataStore();

  Category? get selectedCategory {
    if (_selectedCategoryId == null) return null;

    for (final category in _categories) {
      if (category.id == _selectedCategoryId) {
        return category;
      }
    }

    return null;
  }

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _dataStore.initializeDefaultCategories();
      _loadCategories();
      _listenToChanges();
      _isInitialized = true;
      _lastError = null;
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      _isInitialized = false;
    }

    notifyListeners();
  }

  void _loadCategories() {
    try {
      _categories = _dataStore.getAllCategories();
      _lastError = null;
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    notifyListeners();
  }

  void _listenToChanges() {
    if (_isListenerAttached) return;
    _dataStore.addListener(_loadCategories);
    _isListenerAttached = true;
  }

  void _refreshIfListenerDisabled() {
    if (!_isListenerAttached) {
      _loadCategories();
    }
  }

  void selectCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void clearFilter() {
    _selectedCategoryId = null;
    notifyListeners();
  }

  Future<void> addCategory(Category category) async {
    try {
      await _dataStore.addCategory(category: category);
      _lastError = null;
      _refreshIfListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Future<void> updateCategory(Category category) async {
    try {
      await _dataStore.updateCategory(category: category);
      _lastError = null;
      _refreshIfListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      await _dataStore.deleteCategory(id: id);
      if (_selectedCategoryId == id) {
        _selectedCategoryId = null;
      }
      _lastError = null;
      _refreshIfListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Category? getCategoryById(String? id) {
    if (id == null) return null;

    for (final category in _categories) {
      if (category.id == id) {
        return category;
      }
    }

    return null;
  }

  void clearError() {
    _lastError = null;
    notifyListeners();
  }

  void _setError(Object error, StackTrace stackTrace) {
    _lastError = error.toString();
    debugPrint('CategoryProvider error: $error');
    debugPrintStack(stackTrace: stackTrace);
  }

  @override
  void dispose() {
    if (_isListenerAttached) {
      _dataStore.removeListener(_loadCategories);
      _isListenerAttached = false;
    }
    super.dispose();
  }
}
