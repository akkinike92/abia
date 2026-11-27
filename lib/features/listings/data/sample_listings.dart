import '../domain/listing.dart';
import '../domain/listing_category.dart';

abstract final class SampleListings {
  static const List<Listing> items = [
    Listing(
      id: '1',
      title: 'Vélo de ville',
      description: 'Vélo en bon état, révisé récemment.',
      price: 180.0,
      location: 'Centre-ville',
      category: ListingCategory.sale,
    ),
    Listing(
      id: '2',
      title: 'Appartement meublé',
      description: 'Deux pièces, proche des commerces.',
      price: 650.0,
      location: 'Quartier Nord',
      category: ListingCategory.rental,
    ),
    Listing(
      id: '3',
      title: 'Cours de soutien',
      description: 'Accompagnement scolaire à domicile.',
      price: 15.0,
      location: 'À domicile',
      category: ListingCategory.service,
    ),
    Listing(
      id: '4',
      title: 'Table à manger',
      description: 'Table en bois, six chaises incluses.',
      price: 120.0,
      location: 'Marché central',
      category: ListingCategory.sale,
    ),
    Listing(
      id: '5',
      title: 'Scooter électrique',
      description: 'Location à la journée ou à la semaine.',
      price: 25.0,
      location: 'Zone 3',
      category: ListingCategory.rental,
    ),
    Listing(
      id: '6',
      title: 'Ménage à domicile',
      description: 'Nettoyage complet sur rendez-vous.',
      price: 20.0,
      location: 'Sur place',
      category: ListingCategory.service,
    ),
  ];
}
