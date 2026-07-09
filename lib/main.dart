import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
 
void main() {
  runApp(const BookApp());
}
 
class BookApp extends StatelessWidget {
  const BookApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Livros',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 53, 104, 89),
          primary: const Color.fromARGB(255, 53, 104, 89),
          secondary: const Color.fromARGB(255, 253, 85, 35),
          surface: const Color.fromARGB(255, 255, 255, 230),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 53, 104, 89),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}