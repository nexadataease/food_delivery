import 'package:bwari/feature/food/data/food_models.dart';

const mockRestaurants = <Restaurant>[
  Restaurant(
    id: 'r1',
    name: 'Mama Put Kitchen',
    category: 'Swallow',
    emoji: '🍲',
    rating: 4.7,
    etaMin: 30,
    deliveryFee: 500,
    menu: [
      MenuItem(id: 'r1-1', name: 'Amala & Ewedu', description: 'With gbegiri and assorted meat', price: 2500, emoji: '🍲'),
      MenuItem(id: 'r1-2', name: 'Pounded Yam & Egusi', description: 'Rich egusi soup with beef', price: 3500, emoji: '🥘'),
      MenuItem(id: 'r1-3', name: 'Efo Riro & Eba', description: 'Spinach stew with fish', price: 3000, emoji: '🥬'),
    ],
  ),
  Restaurant(
    id: 'r2',
    name: 'Jollof Junction',
    category: 'Rice',
    emoji: '🍛',
    rating: 4.5,
    etaMin: 25,
    deliveryFee: 600,
    menu: [
      MenuItem(id: 'r2-1', name: 'Jollof Rice & Chicken', description: 'Party jollof with grilled chicken', price: 3500, emoji: '🍛'),
      MenuItem(id: 'r2-2', name: 'Fried Rice & Plantain', description: 'Mixed veg fried rice', price: 3800, emoji: '🍚'),
      MenuItem(id: 'r2-3', name: 'Coconut Rice', description: 'With fried fish', price: 3200, emoji: '🥥'),
    ],
  ),
  Restaurant(
    id: 'r3',
    name: 'Suya Spot Bwari',
    category: 'Grills',
    emoji: '🍢',
    rating: 4.8,
    etaMin: 20,
    deliveryFee: 400,
    menu: [
      MenuItem(id: 'r3-1', name: 'Beef Suya', description: 'Spicy yaji, onions and tomatoes', price: 2500, emoji: '🍢'),
      MenuItem(id: 'r3-2', name: 'Chicken Suya', description: 'Half chicken, grilled', price: 3000, emoji: '🍗'),
      MenuItem(id: 'r3-3', name: 'Asun', description: 'Peppered smoked goat meat', price: 3500, emoji: '🔥'),
    ],
  ),
  Restaurant(
    id: 'r4',
    name: 'Bwari Bakes',
    category: 'Snacks',
    emoji: '🥐',
    rating: 4.3,
    etaMin: 15,
    deliveryFee: 300,
    menu: [
      MenuItem(id: 'r4-1', name: 'Meat Pie', description: 'Freshly baked', price: 800, emoji: '🥧'),
      MenuItem(id: 'r4-2', name: 'Sausage Roll', description: 'Flaky pastry', price: 700, emoji: '🌭'),
      MenuItem(id: 'r4-3', name: 'Chin Chin', description: 'Crunchy, 250g pack', price: 1000, emoji: '🍪'),
    ],
  ),
  Restaurant(
    id: 'r5',
    name: 'Chill Zone Drinks',
    category: 'Drinks',
    emoji: '🥤',
    rating: 4.4,
    etaMin: 15,
    deliveryFee: 300,
    menu: [
      MenuItem(id: 'r5-1', name: 'Zobo', description: 'Chilled hibiscus drink, 500ml', price: 1000, emoji: '🍹'),
      MenuItem(id: 'r5-2', name: 'Chapman', description: 'Classic Nigerian cocktail (non-alcoholic)', price: 2000, emoji: '🍸'),
      MenuItem(id: 'r5-3', name: 'Fruit Smoothie', description: 'Pineapple and banana', price: 2500, emoji: '🥤'),
    ],
  ),
];