import 'ricky_morty_model.dart';

// Represents the paginated API response containing a list of characters and pagination info.
class CharacterResponse {
  // List of characters fetched in the current page.
  final List<Character> characters;

  // URL for the next page of results, if available.
  final String? nextPageUrl;

  const CharacterResponse({
    required this.characters,
    required this.nextPageUrl,
  });

  // Factory constructor to parse CharacterResponse from JSON map data.
  factory CharacterResponse.fromJson(Map<String, dynamic> json) {
    final info = json['info'] as Map<String, dynamic>;
    final results = json['results'] as List;

    return CharacterResponse(
      characters: results
          .map((item) => Character.fromJson(item))
          .toList(),
      nextPageUrl: info['next'] as String?,
    );
  }
}
