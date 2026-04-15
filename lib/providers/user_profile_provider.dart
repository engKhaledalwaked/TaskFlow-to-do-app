import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfileProvider extends ChangeNotifier {
  static const String _nameKey = 'user_name';
  static const String _hobbyKey = 'user_hobby';
  static const String _imagePathKey = 'user_image_path';

  String _name = 'User';
  String _hobby = '';
  String? _imagePath;

  String get name => _name;
  String get hobby => _hobby;
  String? get imagePath => _imagePath;

  bool get hasCustomImage =>
      _imagePath != null &&
      _imagePath!.isNotEmpty &&
      File(_imagePath!).existsSync();

  UserProfileProvider() {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString(_nameKey) ?? 'User';
    _hobby = prefs.getString(_hobbyKey) ?? '';
    _imagePath = prefs.getString(_imagePathKey);
    notifyListeners();
  }

  Future<void> updateName(String name) async {
    _name = name.isEmpty ? 'User' : name;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, _name);
    notifyListeners();
  }

  Future<void> updateHobby(String hobby) async {
    _hobby = hobby;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_hobbyKey, _hobby);
    notifyListeners();
  }

  Future<void> updateImage(String? path) async {
    _imagePath = path;
    final prefs = await SharedPreferences.getInstance();
    if (path != null && path.isNotEmpty) {
      await prefs.setString(_imagePathKey, path);
    } else {
      await prefs.remove(_imagePathKey);
    }
    notifyListeners();
  }

  Future<void> clearImage() async {
    _imagePath = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_imagePathKey);
    notifyListeners();
  }
}
