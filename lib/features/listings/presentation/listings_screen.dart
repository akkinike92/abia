import 'package:abia/features/listings/data/sample_listings.dart';
import 'package:abia/features/listings/domain/listing.dart';
import 'package:abia/features/listings/domain/listing_category.dart';
import 'package:abia/features/listings/presentation/widgets/category_filter.dart';
import 'package:abia/features/listings/presentation/widgets/listing_card.dart';
import 'package:material_ui/material_ui.dart';

class ListingsScreen extends StatefulWidget {
  const ListingsScreen({super.key});

  @override
  State<ListingsScreen> createState() => _ListingsScreenState();
}

class _ListingsScreenState extends State<ListingsScreen> {
  final TextEditingController _searchController = TextEditingController();
  ListingCategory? _category;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Listing> get _visibleListings {
    final query = _query.trim().toLowerCase();

    return SampleListings.items.where((listing) {
      final matchesCategory =
          _category == null || listing.category == _category;
      final matchesQuery = query.isEmpty ||
          listing.title.toLowerCase().contains(query) ||
          listing.description.toLowerCase().contains(query) ||
          listing.location.toLowerCase().contains(query);

      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final listings = _visibleListings;

    return Scaffold(
      appBar: AppBar(title: const Text('Annonces à proximité')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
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
                onChanged: (category) => setState(() => _category = category),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: listings.isEmpty
                  ? const Center(
                      child: Text(
                        'Aucune annonce ne correspond à votre recherche.',
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: listings.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ListingCard(listing: listings[index]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
