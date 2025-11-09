import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../utils/responsive.dart';

class NoCardsDialog extends StatelessWidget {
  final VoidCallback? onSubscribe;
  final VoidCallback? onClose;

  const NoCardsDialog({super.key, this.onSubscribe, this.onClose});

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onSubscribe,
    VoidCallback? onClose,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          NoCardsDialog(onSubscribe: onSubscribe, onClose: onClose),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: Responsive.padding(context, horizontal: 24.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(Responsive.spacing(context, 20)),
        ),
        padding: Responsive.padding(context, all: 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: Responsive.getResponsiveValue(
                context,
                mobile: 80,
                tablet: 100,
                desktop: 120,
              ),
              height: Responsive.getResponsiveValue(
                context,
                mobile: 80,
                tablet: 100,
                desktop: 120,
              ),
              decoration: BoxDecoration(
                color: AppColors.primaryRed.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border,
                size: Responsive.fontSize(context, 48),
                color: AppColors.primaryRed,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 24)),
            Text(
              'Out of swipes',
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 24),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: Responsive.spacing(context, 16)),

            Text(
              'You get 15 free swipes every 3 hours. Subscribe to get unlimited swipes and more!',
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 16),
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: Responsive.spacing(context, 32)),
            SizedBox(
              width: double.infinity,
              height: Responsive.getResponsiveValue(
                context,
                mobile: 56,
                tablet: 60,
                desktop: 64,
              ),
              child: ElevatedButton(
                onPressed: onSubscribe ?? () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryRed,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      Responsive.spacing(context, 12),
                    ),
                  ),
                ),
                child: Text(
                  'Get unlimited swipe for \$9.99/month',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 16),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 12)),
            TextButton(
              onPressed: onClose ?? () => Navigator.of(context).pop(),
              child: Text(
                'I will just wait for more free swipes',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
