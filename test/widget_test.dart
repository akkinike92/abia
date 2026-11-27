import 'package:abia/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('affiche la liste des annonces', (WidgetTester tester) async {
    await tester.pumpWidget(const AbiaApp());

    expect(find.text('Annonces à proximité'), findsOneWidget);
    expect(find.text('Vélo de ville'), findsOneWidget);
    expect(find.text('Appartement meublé'), findsOneWidget);
  });

  testWidgets('filtre les annonces par catégorie', (WidgetTester tester) async {
    await tester.pumpWidget(const AbiaApp());

    await tester.tap(find.widgetWithText(FilterChip, 'Services'));
    await tester.pumpAndSettle();

    expect(find.text('Vélo de ville'), findsNothing);
    expect(find.text('Cours de soutien'), findsOneWidget);
  });

  testWidgets('filtre les annonces par recherche', (WidgetTester tester) async {
    await tester.pumpWidget(const AbiaApp());

    await tester.enterText(find.byType(TextField), 'vélo');
    await tester.pumpAndSettle();

    expect(find.text('Vélo de ville'), findsOneWidget);
    expect(find.text('Appartement meublé'), findsNothing);
  });
}
