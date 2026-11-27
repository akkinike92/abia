import 'package:abia/features/listings/domain/listing_category.dart';
import 'package:material_ui/material_ui.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ListingCategory? selected;
  final ValueChanged<ListingCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FilterChip(
            label: const Text('Toutes'),
            selected: selected == null,
            onSelected: (_) => onChanged(null),
          ),
          for (final category in ListingCategory.values) ...[
            const SizedBox(width: 8),
            FilterChip(
              label: Text(category.label),
              selected: selected == category,
              onSelected: (_) => onChanged(category),
            ),
          ],
        ],
      ),
    );
  }
}
