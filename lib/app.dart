import 'package:abia/core/theme/app_theme.dart';
import 'package:abia/features/listings/data/listings_api.dart';
import 'package:abia/features/listings/presentation/listings_screen.dart';
import 'package:material_ui/material_ui.dart';

class AbiaApp extends StatelessWidget {
  const AbiaApp({super.key, this.listingsApi});

  final ListingsApi? listingsApi;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abia',
      theme: AppTheme.light,
      home: ListingsScreen(listingsApi: listingsApi),
      debugShowCheckedModeBanner: false,
    );
  }
}
