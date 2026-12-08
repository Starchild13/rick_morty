import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:rick_morty/model/ricky_morty_model.dart';
import 'package:rick_morty/model/response_model.dart';


// Service responsible for communicating with the Rick and Morty REST API.
class ApiService {
  // Dio HTTP client instance configured with base options and timeouts.
  final Dio _dio;

  ApiService()
      : _dio = Dio(
    BaseOptions(
      baseUrl: "https://rickandmortyapi.com/api",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // Fetches a page of characters.
  // If nextPageUrl is null, fetches the first page.
  // Otherwise, fetches the page specified by the URL.
  Future<CharacterResponse> getCharacters({
    String? nextPageUrl,
  }) async {
    try {
      final response = await _dio.get(
        nextPageUrl ?? "/character",
      );

      return CharacterResponse.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    } catch (e) {
      debugPrint("Error fetching characters: $e");
      rethrow;
    }
  }

  // Fetches a single character by their unique ID.
  // Offloads JSON parsing to a background isolate.
  Future<Character?> getCharacter(int id) async {
    try {
      final response = await _dio.get("/character/$id");

      return await compute(
        parseSingleCharacter,
        response.data,
      );
    } catch (e) {
      debugPrint("Error fetching character $id: $e");
      return null;
    }
  }

  // Searches for characters matching the given name.
  // Offloads JSON parsing to a background isolate.
  Future<List<Character>> getCharacterByName(
      String name, {
        int limit = 5,
      }) async {
    try {
      final response = await _dio.get(
        "/character",
        queryParameters: {"name": name},
      );

      return await compute(
        parseCharactersWrapper,
        ParseCharactersArgs(response.data, limit),
      );
    } catch (e) {
      debugPrint("Error fetching character search $name: $e");
      return [];
    }
  }
}
