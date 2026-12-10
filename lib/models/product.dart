import 'package:flutter/material.dart';

class Product {
  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String description;
  final Map<String, String> specs;
  final String iconName;
  final String colorHex;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.description,
    required this.specs,
    required this.iconName,
    required this.colorHex,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? {};
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      description: json['description'] as String,
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
      iconName: json['iconName'] as String? ?? 'category',
      colorHex: json['colorHex'] as String? ?? '1E293B',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'price': price,
      'rating': rating,
      'description': description,
      'specs': specs,
      'iconName': iconName,
      'colorHex': colorHex,
    };
  }

  Color get accentColor {
    return Color(int.parse('FF$colorHex', radix: 16));
  }

  IconData get iconData {
    switch (iconName) {
      case 'headphones':
        return Icons.headphones_rounded;
      case 'watch':
        return Icons.watch_rounded;
      case 'keyboard':
        return Icons.keyboard_rounded;
      case 'speaker':
        return Icons.speaker_rounded;
      case 'mouse':
        return Icons.mouse_rounded;
      case 'laptop':
        return Icons.laptop_mac_rounded;
      case 'battery':
        return Icons.battery_charging_full_rounded;
      case 'light':
        return Icons.lightbulb_outline_rounded;
      default:
        return Icons.devices_other_rounded;
    }
  }
}