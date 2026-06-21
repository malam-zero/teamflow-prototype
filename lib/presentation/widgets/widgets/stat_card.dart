import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';
import 'package:teamflow/presentation/widgets/widgets/common_widgets.dart';

class StatCard extends StatelessWidget {
  final String label, value;
  final String? change, subtitle;
  final bool isPositive;
  final IconData icon;
  final Gradient gradient;

  const StatCard(
      {super.key,
      required this.label,
      required this.value,
      this.change,
      this.isPositive = true,
      required this.icon,
      required this.gradient,
      this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, size: 18, color: Colors.white),
              ),
              if (change != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: (isPositive ? AppColors.success : AppColors.error)
                        .withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Row(children: [
                    Icon(isPositive ? Icons.trending_up : Icons.trending_down,
                        size: 12,
                        color:
                            isPositive ? AppColors.success : AppColors.error),
                    const SizedBox(width: 3),
                    Text(change!,
                        style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isPositive
                                ? AppColors.success
                                : AppColors.error)),
                  ]),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value,
              style: GoogleFonts.outfit(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5)),
          const SizedBox(height: 4),
          Text(label,
              style: GoogleFonts.outfit(
                  fontSize: 13, color: AppColors.textSecondary)),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!,
                style: GoogleFonts.outfit(
                    fontSize: 11, color: AppColors.textTertiary))
          ],
        ],
      ),
    );
  }
}
