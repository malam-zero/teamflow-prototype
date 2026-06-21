import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';

class NotificationBell extends StatelessWidget {
  final int count;
  const NotificationBell({super.key, this.count = 0});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border)),
        child: const Icon(Icons.notifications_outlined,
            size: 18, color: AppColors.textSecondary),
      ),
      if (count > 0)
        Positioned(
            top: 6,
            right: 6,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.all(Radius.circular(8))),
              child: Center(
                  child: Text('$count',
                      style: GoogleFonts.outfit(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Colors.white))),
            )),
    ]);
  }
}
