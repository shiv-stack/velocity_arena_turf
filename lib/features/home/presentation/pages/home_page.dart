import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/banner_widget.dart';
import '../widgets/category_card.dart';
import '../widgets/featured_turf_card.dart';
import '../widgets/nearby_turf_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.location_on, color: AppColors.primary),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Downtown Arena', style: Theme.of(context).textTheme.bodyMedium),
            Text('Velocity Arena', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const BannerWidget(),
            const SizedBox(height: 24),
            Row(
              children: const [
                Expanded(child: CategoryCard(title: 'Soccer', count: '12 COURTS', subtitle: 'Fast-paced turf action', color: AppColors.primary, icon: Icons.sports_soccer)),
                SizedBox(width: 16),
                Expanded(child: CategoryCard(title: 'Cricket', count: '8 PITCHES', subtitle: 'Box & Open formats', color: AppColors.secondary, icon: Icons.sports_cricket)),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Featured Turfs', style: Theme.of(context).textTheme.displayMedium),
                TextButton(onPressed: () {}, child: Text('VIEW ALL', style: TextStyle(color: AppColors.textSecondary))),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  FeaturedTurfCard(name: 'The Thunder Dome', rating: '4.9', price: '\$45', type: 'SOCCER • 5-A-SIDE'),
                  SizedBox(width: 16),
                  FeaturedTurfCard(name: 'Stadium X', rating: '4.7', price: '\$50', type: 'MULTI-SPORT'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text('Nearby Turfs', style: Theme.of(context).textTheme.displayMedium),
            const SizedBox(height: 16),
            const NearbyTurfTile(name: 'Skyline Rooftop Turf', distance: '0.8 miles away', status: 'AVAILABLE NOW', price: '\$30', color: Colors.blue),
            const NearbyTurfTile(name: 'The Warehouse Indoor', distance: '1.4 miles away', status: 'FILLING FAST', price: '\$42', statusColor: AppColors.secondary),
            const NearbyTurfTile(name: 'Kick-Off Central', distance: '2.1 miles away', status: 'OPENS AT 4PM', price: '\$35'),
            const SizedBox(height: 80), // Space for floating button if any
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.black, size: 30),
      ),
    );
  }
}
