import 'package:flutter/material.dart';
import 'screens/character_list_screen.dart';

// Entry point of the Flutter application.
void main() {
  runApp(const MyApp());
}

// Root application widget setting up theme and home screen.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick and Morty App',
      // Hide debug banner in top right corner.
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Color scheme seeded with deep purple.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Set CharacterListScreen as the root/home screen.
      home: const CharacterListScreen(title: 'Rick and Morty Characters'),
    );
  }
}
