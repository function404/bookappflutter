import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/storage_service.dart';
import '../widgets/book_card.dart';
 
class FavoritesScreen extends StatefulWidget {
  final List<Book> favorites;
  final VoidCallback onUpdate;
 
  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onUpdate,
  });
 
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}
 
class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<Book> _currentFavorites;
  final StorageService _storageService = StorageService();
 
  @override
  void initState() {
    super.initState();
    _currentFavorites = List.from(widget.favorites);
  }
 
  void _removeFavorite(Book book) {
    setState(() {
      _currentFavorites.removeWhere((b) => b.id == book.id);
    });
    _storageService.saveFavorites(_currentFavorites);
    widget.onUpdate();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meus Favoritos')),
      body: _currentFavorites.isEmpty
          ? const Center(child: Text('Você ainda não tem livros favoritos.'))
          : ListView.builder(
              itemCount: _currentFavorites.length,
              itemBuilder: (context, index) {
                final book = _currentFavorites[index];
                return BookCard(
                  book: book,
                  isFavorite: true,
                  onFavoriteToggle: () => _removeFavorite(book),
                );
              },
            ),
    );
  }
}
