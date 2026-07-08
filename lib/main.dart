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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
