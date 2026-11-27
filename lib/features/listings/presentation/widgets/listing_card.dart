import 'package:abia/features/listings/domain/listing.dart';
import 'package:abia/features/listings/domain/listing_category.dart';
import 'package:material_ui/material_ui.dart';

class ListingCard extends StatelessWidget {
  const ListingCard({super.key, required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(
                  label: Text(listing.category.label),
                  visualDensity: VisualDensity.compact,
                ),
                const Spacer(),
                Text(
                  listing.priceLabel,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(listing.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(listing.description),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16),
                const SizedBox(width: 4),
                Text(listing.location),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
