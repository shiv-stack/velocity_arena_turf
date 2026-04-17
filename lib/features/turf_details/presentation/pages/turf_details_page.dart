import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/amenity_item.dart';
import '../widgets/booking_bar.dart';
import '../widgets/turf_tech_widget.dart';

class TurfDetailsPage extends StatelessWidget {
  const TurfDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Image
            Stack(
              children: [
                Container(
                  height: 350,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1574629810360-7efbbe195018?q=80&w=1000&auto=format&fit=crop'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.black45,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.black45,
                              child: IconButton(
                                icon: const Icon(Icons.share, color: Colors.white),
                                onPressed: () {},
                              ),
                            ),
                            const SizedBox(width: 8),
                            CircleAvatar(
                              backgroundColor: Colors.black45,
                              child: IconButton(
                                icon: const Icon(Icons.notifications_none, color: Colors.white),
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.star, size: 14),
                            SizedBox(width: 4),
                            Text('4.9 (120+ REVIEWS)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'ELITE\nPERFORMANCE\nCENTER',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 32, height: 1.1),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Icon(Icons.location_on, color: AppColors.primary, size: 16),
                          SizedBox(width: 4),
                          Text('Sector 42, Olympic Park Avenue, New York', style: TextStyle(color: Colors.white, fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('CORE AMENITIES', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 2.5,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: const [
                      AmenityItem(icon: Icons.lightbulb_outline, label: 'PRO FLOODLIGHTS'),
                      AmenityItem(icon: Icons.local_parking, label: 'SECURE PARKING'),
                      AmenityItem(icon: Icons.opacity, label: 'WATER STATION'),
                      AmenityItem(icon: Icons.checkroom, label: 'LOCKER ROOMS'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const _DetailsTabs(),
                  const SizedBox(height: 24),
                  const Text(
                    'Experience world-class footballing at the Elite Performance Center. Our FIFA-certified synthetic turf provides the perfect balance of grip and cushioning, reducing impact on joints while maintaining ball speed.',
                    style: TextStyle(color: AppColors.textSecondary, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  const TurfTechWidget(),
                  const SizedBox(height: 32),
                  const Text('LOCATION', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 16),
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.cardBg,
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1524661135-423995f22d0b?q=80&w=800&auto=format&fit=crop'), // Placeholder map
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Space for bottom bar
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: const BookingBar(),
    );
  }
}

class _DetailsTabs extends StatelessWidget {
  const _DetailsTabs();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _TabItem(title: 'OVERVIEW', isActive: true),
        _TabItem(title: 'REVIEWS', isActive: false),
        _TabItem(title: 'RULES', isActive: false),
      ],
    );
  }
}

class _TabItem extends StatelessWidget {
  final String title;
  final bool isActive;
  const _TabItem({required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        if (isActive)
          Container(height: 2, width: 40, color: AppColors.primary),
      ],
    );
  }
}
