import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/core/utils/formatters.dart';
import 'package:bwari/feature/food/data/food_models.dart';
import 'package:bwari/feature/food/data/mock_food_data.dart';
import 'package:bwari/shared/widgets/app_card.dart';
import 'package:bwari/shared/widgets/emoji_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _categories = ['All', 'Rice', 'Swallow', 'Grills', 'Snacks', 'Drinks'];

  String _query = '';
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = mockRestaurants.where((r) {
      final matchesCategory = _category == 'All' || r.category == _category;
      final matchesQuery = q.isEmpty ||
          r.name.toLowerCase().contains(q) ||
          r.menu.any((m) => m.name.toLowerCase().contains(q));
      return matchesCategory && matchesQuery;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        // Location (TODO: use real user location / saved address)
        Text('Deliver to', style: context.caption),
        const SizedBox(height: 2),
        Row(
          children: [
            const Icon(Icons.location_on_rounded,
                color: AppColors.primary, size: 20),
            const SizedBox(width: 4),
            Text('Bwari, Abuja', style: context.h4),
            const Icon(Icons.keyboard_arrow_down_rounded),
          ],
        ),
        const SizedBox(height: 16),

        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: 'Search restaurants or dishes',
            hintStyle: context.body.copyWith(color: AppColors.textMuted),
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted),
          ),
        ),
        const SizedBox(height: 16),

        // Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hungry?',
                        style: context.h3.copyWith(color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(
                      'Order from the best spots in Bwari.',
                      style: context.bodySmall.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const Text('🍛', style: TextStyle(fontSize: 56)),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Categories
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = _categories[i];
              return ChoiceChip(
                label: Text(c),
                selected: c == _category,
                showCheckmark: false,
                onSelected: (_) => setState(() => _category = c),
              );
            },
          ),
        ),
        const SizedBox(height: 20),

        Text('Restaurants near you', style: context.h4),
        const SizedBox(height: 12),

        if (results.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text('No restaurants match your search.',
                  style: context.bodySmall),
            ),
          )
        else
          for (final r in results) _RestaurantCard(restaurant: r),
      ],
    );
  }
}

class _RestaurantCard extends StatelessWidget {
  const _RestaurantCard({required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    final r = restaurant;
    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: () => context.push(AppRoutes.restaurantPath(r.id)),
      child: Row(
        children: [
          EmojiTile(emoji: r.emoji, size: 72),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(r.name, style: context.bodyMedium.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text('${r.category} • ${r.etaMin} min', style: context.bodySmall),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppColors.accent, size: 18),
                    const SizedBox(width: 2),
                    Text(r.rating.toStringAsFixed(1), style: context.caption),
                    Text('  •  Delivery ${naira(r.deliveryFee)}', style: context.caption),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}