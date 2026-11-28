import 'package:abia/core/network/api_client.dart';
import 'package:abia/features/listings/domain/listing.dart';
import 'package:abia/features/listings/domain/listing_category.dart';

class ListingPage {
  const ListingPage({
    required this.items,
    required this.currentPage,
    required this.lastPage,
  });

  final List<Listing> items;
  final int currentPage;
  final int lastPage;

  bool get hasMore => currentPage < lastPage;
}

/// Accès aux endpoints `/listings` du backend Laravel.
class ListingsApi {
  const ListingsApi(this._client);

  final ApiClient _client;

  Future<ListingPage> fetchListings({
    String? query,
    ListingCategory? category,
    int page = 1,
    int perPage = 15,
  }) async {
    final parameters = <String, String>{
      'page': '$page',
      'per_page': '$perPage',
      'sort': 'recent',
    };

    final search = query?.trim();
    if (search != null && search.isNotEmpty) {
      parameters['q'] = search;
    }

    if (category != null) {
      parameters['type'] = category.apiValue;
    }

    final json = await _client.getJson('/listings', queryParameters: parameters);
    final data = json['data'] as List<dynamic>;
    final meta = json['meta'] as Map<String, dynamic>?;

    return ListingPage(
      items: data
          .whereType<Map<String, dynamic>>()
          .map(_parseListing)
          .toList(growable: false),
      currentPage: meta?['current_page'] as int? ?? 1,
      lastPage: meta?['last_page'] as int? ?? 1,
    );
  }

  Listing _parseListing(Map<String, dynamic> json) {
    final media = json['media'] as List<dynamic>? ?? const [];
    final firstMedia = media.isNotEmpty && media.first is Map<String, dynamic>
        ? (media.first as Map<String, dynamic>)['url'] as String?
        : null;

    return Listing(
      id: '${json['id']}',
      title: json['title'] as String? ?? 'Annonce',
      description: json['description'] as String? ?? '',
      price: _parsePrice(json['price']),
      location: _location(json),
      category: _parseCategory(json['type'] as String?),
      imageUrl: firstMedia,
    );
  }

  double _parsePrice(Object? value) => switch (value) {
        num() => value.toDouble(),
        String() => double.tryParse(value) ?? 0,
        _ => 0,
      };

  String _location(Map<String, dynamic> json) {
    final city = json['city'] as String? ?? '';
    final neighborhood = json['neighborhood'] as String?;
    return neighborhood == null || neighborhood.isEmpty
        ? city
        : '$neighborhood, $city';
  }

  ListingCategory _parseCategory(String? type) => switch (type) {
        'rental' => ListingCategory.rental,
        'service' => ListingCategory.service,
        _ => ListingCategory.sale,
      };
}
