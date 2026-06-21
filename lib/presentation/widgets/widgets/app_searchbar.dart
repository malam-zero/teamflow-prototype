import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 280,
      decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border)),
      child: Row(children: [
        const SizedBox(width: 12),
        const Icon(Icons.search, size: 16, color: AppColors.textTertiary),
        const SizedBox(width: 8),
        Expanded(
            child: Text('Search anything...',
                style: GoogleFonts.outfit(
                    fontSize: 13, color: AppColors.textTertiary))),
        Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border)),
          child: Text('⌘K',
              style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w500)),
        ),
      ]),
    );
  }
}
