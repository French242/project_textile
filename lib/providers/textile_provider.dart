import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/textile.dart';

class TextileProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();
  List<Textile> _items = [];
  bool _isLoading = false;

  List<Textile> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> loadTextiles() async {
    _isLoading = true;
    notifyListeners();
    final rows = await _dbHelper.getAllTextiles();
    _items = rows.map((e) => Textile.fromMap(e)).toList();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTextile(Textile t) async {
    await _dbHelper.insertTextile(t.toMap());
    await loadTextiles();
  }

  Future<void> updateTextile(Textile t) async {
    if (t.id != null) {
      await _dbHelper.updateTextile(t.id!, t.toMap());
      await loadTextiles();
    }
  }

  Future<void> deleteTextile(int id) async {
    await _dbHelper.deleteTextile(id);
    await loadTextiles();
  }
}
