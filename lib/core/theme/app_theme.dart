import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color seedColor = Color(0xFF00695C);

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
      );
}
