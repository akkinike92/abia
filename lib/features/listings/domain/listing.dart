import 'listing_category.dart';

class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.category,
    this.imageUrl,
  });

  final String id;
  final String title;
  final String description;
  final double price;
  final String location;
  final ListingCategory category;
  final String? imageUrl;

  String get priceLabel {
    final value = price == price.roundToDouble()
        ? price.toStringAsFixed(0)
        : price.toStringAsFixed(2);
    return '$value XAF';
  }
}
