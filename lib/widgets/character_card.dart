import 'package:flutter/material.dart';
import 'package:rick_morty/model/ricky_morty_model.dart';

// CharacterCard widget displays individual character information inside a styled Material card.
class CharacterCard extends StatelessWidget {
  // The character data model instance containing all details to display.
  final Character character;

  // Constructor taking a required character instance and optional key.
  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    // Return a Card with elevation, margins, rounded corners, and anti-aliasing.
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Container for the character's avatar image loaded from network.
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                character.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                // Fallback widget displayed if image loading fails.
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey,
                  child: const Icon(Icons.broken_image, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Expanded column holding character text attributes.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Character Name header text.
                  Text(
                    character.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Character ID attribute row.
                  _buildStyledText("ID: ", "${character.id}"),
                  const SizedBox(height: 2),
                  // Character Status attribute row.
                  _buildStyledText("Status: ", character.status),
                  const SizedBox(height: 2),
                  // Character Species attribute row.
                  _buildStyledText("Species: ", character.species),
                  const SizedBox(height: 2),
                  // Character Gender attribute row.
                  _buildStyledText("Gender: ", character.gender),
                  const SizedBox(height: 2),
                  // Character Origin attribute row with fallback.
                  _buildStyledText("Origin: ", character.origin['name'] ?? 'Unknown'),
                  const SizedBox(height: 2),
                  // Character Last Known Location attribute row with fallback.
                  _buildStyledText("Location: ", character.location['name'] ?? 'Unknown'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build consistent label-value text rows using RichText.
  Widget _buildStyledText(String label, String value) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14),
        children: [
          // Bold gray label text.
          TextSpan(
            text: label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          // Dark value text.
          TextSpan(
            text: value,
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
