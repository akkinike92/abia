import 'dart:async';

import 'package:abia/core/network/api_client.dart';
import 'package:abia/features/listings/data/listings_api.dart';
import 'package:abia/features/listings/domain/listing.dart';
import 'package:abia/features/listings/domain/listing_category.dart';
import 'package:abia/features/listings/presentation/widgets/category_filter.dart';
import 'package:abia/features/listings/presentation/widgets/listing_card.dart';
import 'package:material_ui/material_ui.dart';

class ListingsScreen extends StatefulWidget {
  const ListingsScreen({super.key, this.listingsApi});

  /// Permet d'injecter un faux client pendant les tests.
  final ListingsApi? listingsApi;

  @override
  State<ListingsScreen> createState() => _ListingsScreenState();
}

class _ListingsScreenState extends State<ListingsScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  ApiClient? _ownedClient;
  late final ListingsApi _listingsApi;

  ListingCategory? _category;
  String _query = '';
  List<Listing> _listings = const [];
  bool _loading = true;
  String? _error;
  int _page = 1;
  bool _hasMore = false;

  @override
  void initState() {
    super.initState();
    final injected = widget.listingsApi;
    if (injected != null) {
      _listingsApi = injected;
    } else {
      _ownedClient = ApiClient();
      _listingsApi = ListingsApi(_ownedClient!);
    }
    _loadListings(refresh: true);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _ownedClient?.dispose();
    super.dispose();
  }

  Future<void> _loadListings({bool refresh = false}) async {
    final page = refresh ? 1 : _page;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await _listingsApi.fetchListings(
        query: _query,
        category: _category,
        page: page,
      );

      if (!mounted) return;

      setState(() {
        _listings = refresh ? result.items : [..._listings, ...result.items];
        _page = result.currentPage;
        _hasMore = result.hasMore;
        _loading = false;
      });
    } on ApiException catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.message;
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String value) {
    setState(() => _query = value);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _loadListings(refresh: true);
    });
  }

  void _onCategoryChanged(ListingCategory? category) {
    setState(() => _category = category);
    _loadListings(refresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Annonces à proximité')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: const InputDecoration(
                  hintText: 'Rechercher une annonce...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CategoryFilter(
                selected: _category,
                onChanged: _onCategoryChanged,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _loadListings(refresh: true),
                child: _buildList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList() {
    if (_loading && _listings.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _listings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: Theme.of(context).colorScheme.error,
                size: 40,
              ),
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => _loadListings(refresh: true),
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      );
    }

    if (_listings.isEmpty) {
      return const Center(
        child: Text('Aucune annonce ne correspond à votre recherche.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _listings.length + (_hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _listings.length) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: _loading
                  ? const CircularProgressIndicator()
                  : OutlinedButton(
                      onPressed: () => _loadListings(),
                      child: const Text('Charger plus'),
                    ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ListingCard(listing: _listings[index]),
        );
      },
    );
  }
}
