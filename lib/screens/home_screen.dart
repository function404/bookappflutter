import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/book_card.dart';
import 'favorites_screen.dart';
 
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  final TextEditingController _searchController = TextEditingController();
  List<Book> _books = [];
  List<Book> _favorites = [];
  bool _isLoading = false;
  String _errorMessage = '';
 
  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }
 
  Future<void> _loadFavorites() async {
    final favs = await _storageService.getFavorites();
    setState(() {
      _favorites = favs;
    });
  }
 
  Future<void> _search() async {
    if (_searchController.text.isEmpty) return;
 
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _books = [];
    });
 
    try {
      final results = await _apiService.searchBooks(_searchController.text);
      setState(() {
        _books = results;
        if (_books.isEmpty) {
          _errorMessage = 'Nenhum livro encontrado.';
        }
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Erro ao buscar dados. Verifique sua conexão.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
 
  void _toggleFavorite(Book book) {
    setState(() {
      if (_favorites.any((b) => b.id == book.id)) {
        _favorites.removeWhere((b) => b.id == book.id);
      } else {
        _favorites.add(book);
      }
    });
    _storageService.saveFavorites(_favorites);
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar Livros'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(
                    favorites: _favorites,
                    onUpdate: _loadFavorites,
                  ),
                ),
              );
              _loadFavorites();
            },
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Busque por título ou autor...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _books = [];
                            _errorMessage = '';
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: (_) => _search(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _search,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Buscar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage.isNotEmpty
                    ? Center(child: Text(_errorMessage))
                    : ListView.builder(
                        itemCount: _books.length,
                        itemBuilder: (context, index) {
                          final book = _books[index];
                          final isFav = _favorites.any((b) => b.id == book.id);
                          return BookCard(
                            book: book,
                            isFavorite: isFav,
                            onFavoriteToggle: () => _toggleFavorite(book),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}