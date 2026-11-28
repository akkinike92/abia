import 'dart:convert';

import 'package:abia/app.dart';
import 'package:abia/core/network/api_client.dart';
import 'package:abia/features/listings/data/listings_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  ListingsApi apiFor(http.Client client) => ListingsApi(
        ApiClient(client: client, baseUrl: 'http://localhost:8000/api'),
      );

  String payload() => jsonEncode({
        'data': [
          {
            'id': 1,
            'title': 'Vélo de ville',
            'description': 'Vélo en bon état',
            'price': '250.00',
            'city': 'Libreville',
            'type': 'sale',
            'media': [],
          },
          {
            'id': 2,
            'title': 'Appartement meublé',
            'description': 'Deux chambres',
            'price': '150000',
            'city': 'Port-Gentil',
            'type': 'rental',
            'media': [],
          },
          {
            'id': 3,
            'title': 'Cours de soutien',
            'description': 'Mathématiques',
            'price': '5000',
            'city': 'Franceville',
            'type': 'service',
            'media': [],
          },
        ],
        'meta': {'current_page': 1, 'last_page': 1},
      });

  testWidgets('affiche les annonces renvoyées par l’API', (tester) async {
    final client = MockClient((request) async => http.Response(
          payload(),
          200,
          headers: {'content-type': 'application/json'},
        ));

    await tester.pumpWidget(AbiaApp(listingsApi: apiFor(client)));
    await tester.pumpAndSettle();

    expect(find.text('Annonces à proximité'), findsOneWidget);
    expect(find.text('Vélo de ville'), findsOneWidget);
    expect(find.text('Appartement meublé'), findsOneWidget);
    expect(find.text('250 XAF'), findsOneWidget);
  });

  testWidgets('filtre les annonces par catégorie via l’API', (tester) async {
    Uri? lastUri;
    final client = MockClient((request) async {
      lastUri = request.url;
      return http.Response(
        payload(),
        200,
        headers: {'content-type': 'application/json'},
      );
    });

    await tester.pumpWidget(AbiaApp(listingsApi: apiFor(client)));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'Services'));
    await tester.pumpAndSettle();

    expect(lastUri?.queryParameters['type'], 'service');
    expect(lastUri?.path, '/api/listings');
  });

  testWidgets('affiche une erreur et permet de réessayer', (tester) async {
    final client = MockClient(
      (_) async => http.Response('{"message":"Serveur indisponible."}', 503),
    );

    await tester.pumpWidget(AbiaApp(listingsApi: apiFor(client)));
    await tester.pumpAndSettle();

    expect(find.text('Serveur indisponible.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Réessayer'), findsOneWidget);
  });
}
