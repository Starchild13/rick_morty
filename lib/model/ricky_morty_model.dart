// Represents a Rick and Morty character entity.
class Character {
  // Unique identifier of the character.
  final int id;
  // Name of the character.
  final String name;
  // Status of the character ('Alive', 'Dead', or 'unknown').
  final String status;
  // Species of the character.
  final String species;
  // Type or subspecies of the character.
  final String type;
  // Gender of the character ('Female', 'Male', 'Genderless', or 'unknown').
  final String gender;
  // Origin location name and URL.
  final Map<String, dynamic> origin;
  // Last known location endpoint name and URL.
  final Map<String, dynamic> location;
  // Link to the character's image.
  final String image;
  // List of episodes in which this character appeared.
  final List<String> episode;
  // Link to the character's own URL endpoint.
  final String url;
  // Time at which the character was created in the database.
  final String created;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    required this.created,
  });

  // Creates a Character instance from JSON map data with safe type casting and fallbacks.
  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name'] ?? '',
      status: json['status'] ?? '',
      species: json['species'] ?? '',
      type: json['type'] ?? '',
      gender: json['gender'] ?? '',
      origin: json['origin'] is Map<String, dynamic>
          ? json['origin']
          : <String, dynamic>{},
      location: json['location'] is Map<String, dynamic>
          ? json['location']
          : <String, dynamic>{},
      image: json['image'] ?? '',
      episode: json['episode'] != null
          ? List<String>.from(json['episode'])
          : [],
      url: json['url'] ?? '',
      created: json['created'] ?? '',
    );
  }

  // Converts the Character instance into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'type': type,
      'gender': gender,
      'origin': origin,
      'location': location,
      'image': image,
      'episode': episode,
      'url': url,
      'created': created,
    };
  }
}

// Parses a list of characters from raw response data and enforces an optional limit.
// Runs on a separate isolate to prevent UI jank.
List<Character> parseCharacters(dynamic responseData, int limit) {
  final List<dynamic> results = responseData is Map && responseData.containsKey('results')
      ? responseData['results']
      : (responseData is List ? responseData : []);
  final allCharacters = results.map((json) => Character.fromJson(json)).toList();
  // Return only up to the specified limit
  return allCharacters.length > limit ? allCharacters.sublist(0, limit) : allCharacters;
}

// Parses a single character from raw response data.
// Runs on a separate isolate.
Character parseSingleCharacter(dynamic responseData) {
  return Character.fromJson(responseData is Map<String, dynamic> ? responseData : {});
}

// Argument holder class for passing multiple arguments (responseData and limit)
// across isolates via compute.
class ParseCharactersArgs {
  final dynamic responseData;
  final int limit;
  ParseCharactersArgs(this.responseData, this.limit);
}

// Wrapper function required by compute to unpack ParseCharactersArgs
// and invoke parseCharacters.
List<Character> parseCharactersWrapper(ParseCharactersArgs args) {
  return parseCharacters(args.responseData, args.limit);
}
