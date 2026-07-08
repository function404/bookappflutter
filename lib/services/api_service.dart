import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';
 
class ApiService {
  static const String baseUrl = 'https://openlibrary.org/search.json';
 
  Future<List<Book>> searchBooks(String query) async {
    final response = await http.get(Uri.parse('$baseUrl?q=$query&limit=15'));
 
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List docs = data['docs'];
      return docs.map((json) => Book.fromJson(json)).toList();
    } else {
      throw Exception('Falha ao buscar livros');
    }
  }
}