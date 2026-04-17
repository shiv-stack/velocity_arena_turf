import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/date_picker_item.dart';
import '../widgets/slot_grid.dart';

class SessionSelectionPage extends StatelessWidget {
  const SessionSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Select Session', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image (Condensed)
            Container(
              height: 180,
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1551958219-acbc608c6377?q=80&w=800&auto=format&fit=crop'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.black38, BlendMode.darken),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text('ELITE ARENA 1', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('VELOCITY TURF', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24)),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: AppColors.primary, size: 14),
                      SizedBox(width: 4),
                      Text('South District • 5v5', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('September 2024', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      TextButton(onPressed: () {}, child: const Text('Full Calendar', style: TextStyle(color: AppColors.primary))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 90,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        DatePickerItem(day: 'MON', date: '12', isSelected: true),
                        DatePickerItem(day: 'TUE', date: '13', isSelected: false),
                        DatePickerItem(day: 'WED', date: '14', isSelected: false),
                        DatePickerItem(day: 'THU', date: '15', isSelected: false),
                        DatePickerItem(day: 'FRI', date: '16', isSelected: false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const _SectionHeader(icon: Icons.wb_sunny_outlined, title: 'MORNING SESSIONS'),
                  const SizedBox(height: 16),
                  const SlotGrid(slots: [
                    {'time': '06:00', 'status': 'AVAILABLE'},
                    {'time': '07:00', 'status': 'BOOKED'},
                    {'time': '08:00', 'status': 'AVAILABLE'},
                  ]),
                  const SizedBox(height: 32),
                  const _SectionHeader(icon: Icons.wb_twilight, title: 'AFTERNOON SESSIONS'),
                  const SizedBox(height: 16),
                  const SlotGrid(slots: [
                    {'time': '14:00', 'status': 'AVAILABLE'},
                    {'time': '15:00', 'status': 'SELECTED'},
                    {'time': '16:00', 'status': 'AVAILABLE'},
                  ]),
                  const SizedBox(height: 120), // Padding for summary bar
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: const _PaymentSummaryBar(),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.secondary, size: 20),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2)),
      ],
    );
  }
}

class _PaymentSummaryBar extends StatelessWidget {
  const _PaymentSummaryBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF15170E),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, -5))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('SELECTED SLOT', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text('Mon, 12 Sept', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(width: 8),
                      Container(width: 4, height: 4, decoration: const BoxDecoration(color: AppColors.textSecondary, shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      const Text('15:00 - 16:00', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('TOTAL', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
                  const Text('\$45.00', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('PROCEED TO PAY', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, fontStyle: FontStyle.italic)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
