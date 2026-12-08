import 'package:flutter/material.dart';
import '../widgets/character_card.dart';
import '../model/ricky_morty_model.dart';
import '../services/api_service.dart';
import 'character_detail_screen.dart';

// CharacterListScreen is the primary stateful view for browsing, searching,
// and infinitely scrolling through Rick and Morty characters.
class CharacterListScreen extends StatefulWidget {
  final String title;

  const CharacterListScreen({super.key, required this.title});

  @override
  State<CharacterListScreen> createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends State<CharacterListScreen> {
  // Service instance handling API requests to the Rick and Morty backend.
  final ApiService _apiService = ApiService();

  // ScrollController managing the list scroll position for infinite pagination.
  final ScrollController _scrollController = ScrollController();

  // TextEditingController managing search input state.
  final TextEditingController _searchController = TextEditingController();

  // In-memory cache of characters currently displayed on screen.
  List<Character> _characters = [];

  // API URL for fetching the next pagination page (null if no more pages exist).
  String? _nextPageUrl;

  // Granular UI state flags for robust loading, pagination, and error handling.
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isSearching = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Register scroll listener to detect when user approaches the bottom of the list.
    _scrollController.addListener(_onScroll);
    // Kick off initial data fetch upon screen mount.
    _fetchCharacters();
  }

  @override
  void dispose() {
    // Lifecycle cleanup: explicitly dispose controllers to prevent memory leaks.
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // Fetches a page of characters. If [url] is provided, performs pagination append.
  // Otherwise, performs initial load or refresh.
  Future<void> _fetchCharacters({String? url}) async {
    // Guard against concurrent overlapping fetch requests.
    if (_isLoading || _isLoadingMore) return;

    setState(() {
      if (url == null) {
        _isLoading = true; // Full-screen loading indicator for initial fetch / refresh
      } else {
        _isLoadingMore = true; // Bottom spinner for pagination
      }
      _errorMessage = null;
    });

    try {
      final response = await _apiService.getCharacters(nextPageUrl: url);
      setState(() {
        if (url == null) {
          _characters = response.characters;
        } else {
          // Append new page items to existing list for infinite scrolling
          _characters.addAll(response.characters);
        }
        _nextPageUrl = response.nextPageUrl;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
        _isLoadingMore = false;
      });
    }
  }

  // Queries the API for characters matching the search [query].
  // Resets pagination as search results are a flat filtered list.
  Future<void> _searchCharacters(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _isSearching = false;
      });
      _fetchCharacters();
      return;
    }

    setState(() {
      _isSearching = true;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final results = await _apiService.getCharacterByName(query.trim());
      setState(() {
        _characters = results;
        _nextPageUrl = null; // Disable infinite pagination during search results
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  // Scroll listener that triggers pagination when the user scrolls within 200 pixels
  // of the bottom of the list.
  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      if (_nextPageUrl != null && !_isLoadingMore && !_isSearching) {
        _fetchCharacters(url: _nextPageUrl);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Home',
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
        ],
        // Persistent search bar pinned inside the app bar bottom slot.
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search characters by name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _searchCharacters('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (value) => _searchCharacters(value),
              onChanged: (value) {
                if (value.isEmpty) {
                  _searchCharacters('');
                }
              },
            ),
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  // Determines which UI state widget to render based on loading, error, and data availability.
  Widget _buildBody() {
    // 1. Initial loading state: display centered spinner.
    if (_isLoading && _characters.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Error state: display failure description and retry button.
    if (_errorMessage != null && _characters.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: $_errorMessage', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _fetchCharacters(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // 3. Empty results state: display placeholder text when list has no items.
    if (_characters.isEmpty) {
      return const Center(
        child: Text('No characters found.'),
      );
    }

    // 4. Data populated state: render scrollable list wrapped in RefreshIndicator for pull-to-refresh.
    return RefreshIndicator(
      onRefresh: () => _fetchCharacters(),
      child: ListView.builder(
        controller: _scrollController,
        // Add 1 extra item slot at the bottom for pagination loading indicator if more pages exist.
        itemCount: _characters.length + (_nextPageUrl != null ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < _characters.length) {
            final character = _characters[index];
            return InkWell(
              onTap: () {
                // Navigate to detail screen passing the selected character's unique id.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CharacterDetailScreen(id: character.id),
                  ),
                );
              },
              child: CharacterCard(character: character),
            );
          } else {
            // Render pagination loading spinner at the list footer.
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      ),
    );
  }
}
