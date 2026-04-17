import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SlotGrid extends StatelessWidget {
  final List<Map<String, String>> slots;

  const SlotGrid({super.key, required this.slots});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.5,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: slots.length,
      itemBuilder: (context, index) {
        final slot = slots[index];
        final bool isSelected = slot['status'] == 'SELECTED';
        final bool isBooked = slot['status'] == 'BOOKED';

        return Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFD9FF80).withOpacity(0.3) : AppColors.cardBg,
            borderRadius: BorderRadius.circular(8),
            border: isSelected ? Border.all(color: AppColors.primary, width: 2) : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                slot['time']!,
                style: TextStyle(
                  color: isBooked ? AppColors.textSecondary : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                slot['status']!,
                style: TextStyle(
                  color: isSelected ? AppColors.primary : isBooked ? Colors.red.withOpacity(0.5) : AppColors.primary.withOpacity(0.6),
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
