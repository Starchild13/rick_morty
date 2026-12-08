import 'package:flutter/material.dart';
import '../model/ricky_morty_model.dart';
import '../services/api_service.dart';

// CharacterDetailScreen fetches and displays details for a single character by id.
class CharacterDetailScreen extends StatelessWidget {
  final int id;

  const CharacterDetailScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    // Instance of ApiService
    final ApiService apiService = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Character Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Home',
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
        ],
      ),
      body: FutureBuilder<Character?>(
        future: apiService.getCharacter(id),
        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Error state
          if (snapshot.hasError) {
            return const Center(
              child: Text('Failed to load character.'),
            );
          }

          // No data or character not found
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text('Character not found.'),
            );
          }

          // Character data loaded successfully
          final character = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Centered smaller character image
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      character.image,
                      width: 160,
                      height: 160,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Character name centered
                Text(
                  character.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                // Character attribute details
                Text('Status: ${character.status}'),
                const SizedBox(height: 6),
                Text('Species: ${character.species}'),
                const SizedBox(height: 6),
                Text('Gender: ${character.gender}'),
                const SizedBox(height: 6),
                Text('Origin: ${character.origin['name'] ?? 'Unknown'}'),
                const SizedBox(height: 6),
                Text('Location: ${character.location['name'] ?? 'Unknown'}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
