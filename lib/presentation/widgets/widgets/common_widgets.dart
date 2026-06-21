import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';

// ── Glass Card ──────────────────────────────────────────────
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double blurStrength;
  final Color? borderColor;
  final Gradient? gradient;
  final VoidCallback? onTap;

  const GlassCard(
      {super.key,
      required this.child,
      this.padding,
      this.borderRadius = AppRadius.lg,
      this.blurStrength = 12,
      this.borderColor,
      this.gradient,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurStrength, sigmaY: blurStrength),
          child: Container(
            padding: padding ?? const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              gradient: gradient ??
                  LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.06),
                        Colors.white.withValues(alpha: 0.02)
                      ]),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                  color: borderColor ?? Colors.white.withValues(alpha: 0.08),
                  width: 1),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ── Surface Card ─────────────────────────────────────────────
class SurfaceCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final Color? color;
  final List<BoxShadow>? boxShadow;

  const SurfaceCard(
      {super.key,
      required this.child,
      this.padding,
      this.borderRadius = AppRadius.lg,
      this.onTap,
      this.color,
      this.boxShadow});

  @override
  State<SurfaceCard> createState() => _SurfaceCardState();
}

class _SurfaceCardState extends State<SurfaceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: widget.padding ?? const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: _hovered && widget.onTap != null
                ? AppColors.bgCardHover
                : widget.color ?? AppColors.bgCard,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
                color: _hovered && widget.onTap != null
                    ? AppColors.borderLight
                    : AppColors.border),
            boxShadow: widget.boxShadow ?? AppShadows.card,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}




// ── Stat Card ────────────────────────────────────────────────


// ── User Avatar ──────────────────────────────────────────────
class UserAvatar extends StatelessWidget {
  final String name;
  final Color color;
  final double size;
  final bool isOnline;

  const UserAvatar(
      {super.key,
      required this.name,
      required this.color,
      this.size = 36,
      this.isOnline = false});

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [color, color.withValues(alpha: 0.6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(size / 2),
        ),
        child: Center(
            child: Text(_initials,
                style: GoogleFonts.outfit(
                    fontSize: size * 0.33,
                    fontWeight: FontWeight.w700,
                    color: Colors.white))),
      ),
      if (isOnline)
        Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.28,
              height: size * 0.28,
              decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(size),
                  border: Border.all(color: AppColors.bgCard, width: 1.5)),
            )),
    ]);
  }
}

// ── Priority Badge ───────────────────────────────────────────
class PriorityBadge extends StatelessWidget {
  final String priority;
  const PriorityBadge({super.key, required this.priority});

  Color get _color {
    switch (priority.toLowerCase()) {
      case 'urgent':
        return AppColors.error;
      case 'high':
        return AppColors.warning;
      case 'medium':
        return AppColors.primary;
      default:
        return AppColors.textTertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: _color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(color: _color.withValues(alpha: 0.3))),
      child: Text(priority,
          style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: _color,
              letterSpacing: 0.3)),
    );
  }
}

// ── Status Badge ─────────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  Color get _color {
    switch (status.toLowerCase()) {
      case 'done':
      case 'completed':
        return AppColors.success;
      case 'in progress':
      case 'in_progress':
        return AppColors.primary;
      case 'review':
      case 'in review':
        return AppColors.warning;
      case 'blocked':
        return AppColors.error;
      default:
        return AppColors.textTertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: _color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.full)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
                color: _color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 5),
        Text(status,
            style: GoogleFonts.outfit(
                fontSize: 11, fontWeight: FontWeight.w600, color: _color)),
      ]),
    );
  }
}

// ── App Search Bar ───────────────────────────────────────────

// ── Section Header ───────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final Widget? trailing;

  const SectionHeader(
      {super.key,
      required this.title,
      this.action,
      this.onAction,
      this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title,
          style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              letterSpacing: -0.2)),
      if (trailing != null)
        trailing!
      else if (action != null)
        GestureDetector(
            onTap: onAction,
            child: Text(action!,
                style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary))),
    ]);
  }
}

// ── App Progress Bar ─────────────────────────────────────────
class AppProgressBar extends StatelessWidget {
  final double value;
  final Color? color;
  final double height;
  final String? label;

  const AppProgressBar(
      {super.key,
      required this.value,
      this.color,
      this.height = 6,
      this.label});

  Color get _barColor {
    if (value > 0.7) return AppColors.success;
    if (value > 0.4) return AppColors.warning;
    return color ?? AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (label != null) ...[
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label!,
              style: GoogleFonts.outfit(
                  fontSize: 11, color: AppColors.textTertiary)),
          Text('${(value * 100).toInt()}%',
              style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary)),
        ]),
        const SizedBox(height: 6),
      ],
      ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: LinearProgressIndicator(
            value: value,
            minHeight: height,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(color ?? _barColor)),
      ),
    ]);
  }
}

// ── App Chip ─────────────────────────────────────────────────
class AppChip extends StatelessWidget {
  final String label;
  final Color? color;
  final IconData? icon;
  final bool outlined;

  const AppChip(
      {super.key,
      required this.label,
      this.color,
      this.icon,
      this.outlined = false});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : c.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: c.withValues(alpha: outlined ? 0.6 : 0.25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 11, color: c),
          const SizedBox(width: 4)
        ],
        Text(label,
            style: GoogleFonts.outfit(
                fontSize: 11, fontWeight: FontWeight.w500, color: c)),
      ]),
    );
  }
}

// ── Notification Bell ─────────────────────────────────────────

// ── Line Chart Painter ────────────────────────────────────────
class LineChartPainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final bool showDots;

  const LineChartPainter(
      {required this.data, required this.color, this.showDots = false});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;
    final maxValue = data.reduce(math.max);
    final minValue = data.reduce(math.min);
    final range = (maxValue - minValue).abs();
    final effectiveRange = range < 1 ? 1.0 : range;

    final points = <Offset>[];
    for (var i = 0; i < data.length; i++) {
      final x = (i / (data.length - 1)) * size.width;
      final normalized = (data[i] - minValue) / effectiveRange;
      final y =
          size.height - (normalized * size.height * 0.85) - size.height * 0.075;
      points.add(Offset(x, y));
    }

    final fillPath = Path();
    fillPath.moveTo(points.first.dx, size.height);
    fillPath.lineTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final cpX = (prev.dx + curr.dx) / 2;
      fillPath.cubicTo(cpX, prev.dy, cpX, curr.dy, curr.dx, curr.dy);
    }
    fillPath.lineTo(points.last.dx, size.height);
    fillPath.close();

    canvas.drawPath(
        fillPath,
        Paint()
          ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color.withValues(alpha: 0.25),
                color.withValues(alpha: 0.0)
              ]).createShader(Rect.fromLTWH(0, 0, size.width, size.height)));

    final linePath = Path();
    linePath.moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final cpX = (prev.dx + curr.dx) / 2;
      linePath.cubicTo(cpX, prev.dy, cpX, curr.dy, curr.dx, curr.dy);
    }
    canvas.drawPath(
        linePath,
        Paint()
          ..color = color
          ..strokeWidth = 2.5
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);

    if (showDots) {
      for (final point in points) {
        canvas.drawCircle(point, 4, Paint()..color = color);
        canvas.drawCircle(point, 2.5, Paint()..color = AppColors.bgCard);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ── Donut Chart Painter ───────────────────────────────────────
class DonutChartPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;

  const DonutChartPainter({required this.values, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 10;
    final strokeWidth = radius * 0.35;
    final innerRadius = radius - strokeWidth;
    final total = values.reduce((a, b) => a + b);
    double startAngle = -math.pi / 2;

    for (var i = 0; i < values.length; i++) {
      final sweep = (values[i] / total) * 2 * math.pi;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerRadius + strokeWidth / 2),
        startAngle,
        sweep - 0.04,
        false,
        Paint()
          ..color = colors[i % colors.length]
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
