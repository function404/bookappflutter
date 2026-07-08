import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';
 
class StorageService {
  static const String key = 'favorites_books';
 
  Future<void> saveFavorites(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> booksJson = books.map((b) => json.encode(b.toMap())).toList();
    await prefs.setStringList(key, booksJson);
  }
 
  Future<List<Book>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? booksJson = prefs.getStringList(key);
    if (booksJson == null) return [];
    return booksJson.map((str) => Book.fromMap(json.decode(str))).toList();
  }
}