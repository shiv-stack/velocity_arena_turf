import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum AlertType { success, error, info }

class KineticAlert {
  static void show(BuildContext context, {
    required String message,
    AlertType type = AlertType.error,
  }) {
    final color = type == AlertType.error 
      ? AppColors.secondary 
      : type == AlertType.success 
        ? AppColors.primary 
        : Colors.blue;

    final icon = type == AlertType.error 
      ? Icons.error_outline 
      : type == AlertType.success 
        ? Icons.check_circle_outline 
        : Icons.info_outline;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.5), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      type == AlertType.error ? 'CRITICAL ERROR' : type == AlertType.success ? 'SUCCESS' : 'INFO',
                      style: TextStyle(
                        color: color,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                icon: const Icon(Icons.close, color: Colors.white24, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
