import 'package:flutter/foundation.dart';

@immutable
class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
  });

  final String id;
  final String name;
  final String description;
  final int price; // naira
  final String emoji;
}

@immutable
class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.category,
    required this.emoji,
    required this.rating,
    required this.etaMin,
    required this.deliveryFee,
    required this.menu,
  });

  final String id;
  final String name;
  final String category;
  final String emoji;
  final double rating;
  final int etaMin;
  final int deliveryFee; // naira
  final List<MenuItem> menu;
}