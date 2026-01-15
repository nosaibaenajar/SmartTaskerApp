import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class AppDialogs {

  static Future<void> showSuccessDialog({
    required BuildContext context,
    required String title,
    required String message,
    Widget? summary,
    String buttonText = 'تم',
    int popTimes = 2,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            if (summary != null) ...[
              const SizedBox(height: 16),
              summary,
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {

              Navigator.pop(ctx);


              for (int i = 1; i < popTimes; i++) {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              }
            },
            child: Text(
              buttonText,
              style: const TextStyle(
                color: AppColors.navy,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Future<bool> showConfirmCancelDialog({
    required BuildContext context,
    String title = 'تأكيد الإلغاء',
    required String message,
    String stayText = 'البقاء',
    String cancelText = 'إلغاء',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              stayText,
              style: const TextStyle(color: AppColors.navy),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              cancelText,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    return result ?? false;
  }
}