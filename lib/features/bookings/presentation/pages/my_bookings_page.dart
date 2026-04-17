import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/booking_card.dart';
import '../widgets/next_match_card.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.location_on, color: AppColors.primary),
        ),
        title: Text('Velocity Arena', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const Text('My Bookings', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, height: 1)),
            const Text('ACTIVE SEASON', style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            
            // Toggle Tabs
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF15170E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9FF80).withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(child: Text('Upcoming', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))),
                    ),
                  ),
                  const Expanded(
                    child: Center(child: Text('Completed', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            const BookingCard(
              name: 'Champions Arena',
              location: 'Downtown Sports Complex',
              date: 'OCT 24, 2023',
              time: '19:00 - 20:30',
              type: 'SOCCER',
              imageUrl: 'https://images.unsplash.com/photo-1551958219-acbc608c6377?q=80&w=800&auto=format&fit=crop',
            ),
            const SizedBox(height: 16),
            const BookingCard(
              name: 'The Oval Turf',
              location: 'East Side Pavilion',
              date: 'OCT 28, 2023',
              time: '06:00 - 08:00',
              type: 'CRICKET',
              color: AppColors.secondary,
              imageUrl: 'https://images.unsplash.com/photo-1524661135-423995f22d0b?q=80&w=800&auto=format&fit=crop',
            ),
            const SizedBox(height: 24),
            const NextMatchCard(),
            const SizedBox(height: 48),
            
            const Text(
              'Missing the Action?',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your completed sessions will appear here after the referee whistles the end. Keep playing to climb the local leaderboards.',
              style: TextStyle(color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Text('EXPLORE NEW TURFS', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  label: const Icon(Icons.arrow_forward, color: AppColors.primary, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
