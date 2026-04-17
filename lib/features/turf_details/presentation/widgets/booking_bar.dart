import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../session/presentation/pages/session_selection_page.dart';

class BookingBar extends StatelessWidget {
  const BookingBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF15170E),
        border: Border(top: BorderSide(color: AppColors.greyDark, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TOTAL PER HOUR', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(text: '\$45.00', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
                      TextSpan(text: ' USD', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SessionSelectionPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('BOOK NOW', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, fontStyle: FontStyle.italic)),
            ),
          ),
        ],
      ),
    );
  }
}

// Extension to add cardStyleFrom if not available or just use regular styleFrom
extension ElevatedButtonStyles on ElevatedButton {
  static ButtonStyle cardStyleFrom({
    required Color backgroundColor,
    required Color foregroundColor,
    required EdgeInsets padding,
    required OutlinedBorder shape,
    required double elevation,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      padding: padding,
      shape: shape,
      elevation: elevation,
    );
  }
}
