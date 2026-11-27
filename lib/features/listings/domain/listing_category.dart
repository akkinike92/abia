enum ListingCategory { sale, rental, service }

extension ListingCategoryLabel on ListingCategory {
  String get label => switch (this) {
        ListingCategory.sale => 'Vente',
        ListingCategory.rental => 'Location',
        ListingCategory.service => 'Services',
      };
}
