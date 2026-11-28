enum ListingCategory { sale, rental, service }

extension ListingCategoryLabel on ListingCategory {
  String get label => switch (this) {
        ListingCategory.sale => 'Vente',
        ListingCategory.rental => 'Location',
        ListingCategory.service => 'Services',
      };

  /// Valeur attendue par le filtre `type` de l'API Laravel.
  String get apiValue => switch (this) {
        ListingCategory.sale => 'sale',
        ListingCategory.rental => 'rental',
        ListingCategory.service => 'service',
      };
}
