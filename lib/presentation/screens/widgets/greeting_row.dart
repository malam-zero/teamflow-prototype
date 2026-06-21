import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';
import 'package:teamflow/presentation/widgets/widgets/gradient_button.dart';

class GreetingRow extends StatelessWidget {
  const GreetingRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning, Alex 👋',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'You have 12 tasks due today and 3 meetings',
                style: GoogleFonts.outfit(
                    fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
        ),
        GradientButton(
          label: 'New Project',
          icon: Icons.add,
          height: 45,
          onPressed: () {},
        ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
      ],
    );
  }
}
