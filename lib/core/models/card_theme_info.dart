// =========================================================
// lib/models/card_theme.dart - Data model for card themes
// =========================================================
import 'dart:ui';

class CardThemeInfo {
  final String name;
  final Color cardColor;
  final Color textColor;
  final Color categoryColor;
  final bool isGlass;

  CardThemeInfo({
    required this.name,
    required this.cardColor,
    required this.textColor,
    required this.categoryColor,
    this.isGlass = false,
  });
}
