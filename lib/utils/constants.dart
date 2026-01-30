import 'package:flutter/material.dart';

class AppColors {
  static const primary = Colors.blue;
  static const secondary = Colors.orange;
  static const success = Colors.green;
  static const danger = Colors.red;
  static const warning = Colors.amber;
}

class Categories {
  static const List<String> list = [
    'إلكترونيات',
    'أثاث',
    'قرطاسية',
    'ملابس',
    'طعام',
    'أخرى',
  ];

  static IconData getIcon(String category) {
    switch (category) {
      case 'إلكترونيات':
        return Icons.devices;
      case 'أثاث':
        return Icons.chair;
      case 'قرطاسية':
        return Icons.edit;
      case 'ملابس':
        return Icons.checkroom;
      case 'طعام':
        return Icons.fastfood;
      default:
        return Icons.inventory_2;
    }
  }
}
