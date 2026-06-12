import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app_theme.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _TopBar(),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 800;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _GreetingRow(),
                      const SizedBox(height: 24),
                      _StatsGrid(isWide: isWide),
                      const SizedBox(height: 28),
                      if (isWide) _WideChartRow() else _NarrowChartColumn(),
                      const SizedBox(height: 28),
                      _ProjectsSection(),
                      const SizedBox(height: 28),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 3, child: _ActivitySection()),
                            const SizedBox(width: 20),
                            Expanded(flex: 2, child: _TeamSummaryCard()),
                          ],
                        )
                      else ...[
                        _ActivitySection(),
                        const SizedBox(height: 20),
                        _TeamSummaryCard(),
                      ],
                      const SizedBox(height: 24),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TOP BAR
// ============================================================
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.bgSurface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          const AppSearchBar(),
          const Spacer(),
          const NotificationBell(count: 3),
          const SizedBox(width: 12),
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const UserAvatar(
                    name: 'Alex Morgan',
                    color: AppColors.primary,
                    size: 26,
                    isOnline: true),
                const SizedBox(width: 8),
                Text(
                  'Alex Morgan',
                  style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.expand_more,
                    size: 14, color: AppColors.textTertiary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// GREETING
// ============================================================
class _GreetingRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning, Alex 👋',
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'You have 12 tasks due today and 3 meetings',
              style: GoogleFonts.outfit(
                  fontSize: 14, color: AppColors.textSecondary),
            ),
          ],
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
        GradientButton(
          label: 'New Project',
          icon: Icons.add,
          height: 42,
          onPressed: () {},
        ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
      ],
    );
  }
}

// ============================================================
// STATS GRID
// ============================================================
class _StatsGrid extends StatelessWidget {
  final bool isWide;
  const _StatsGrid({required this.isWide});

  @override
  Widget build(BuildContext context) {
    final stats = [
      const _StatData(
          label: 'Total Projects',
          value: '24',
          change: '+3',
          isPositive: true,
          icon: Icons.folder_outlined,
          gradient: AppColors.primaryGradient,
          subtitle: '6 launching soon'),
      const _StatData(
          label: 'Active Tasks',
          value: '138',
          change: '+12',
          isPositive: true,
          icon: Icons.task_alt_outlined,
          gradient: AppColors.accentGradient,
          subtitle: '32 due this week'),
      const _StatData(
          label: 'Team Members',
          value: '18',
          change: '+2',
          isPositive: true,
          icon: Icons.group_outlined,
          gradient: AppColors.purpleGradient,
          subtitle: '14 online now'),
      const _StatData(
          label: 'Completion Rate',
          value: '87%',
          change: '+5%',
          isPositive: true,
          icon: Icons.trending_up_outlined,
          gradient: AppColors.successGradient,
          subtitle: 'vs 82% last month'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth > 700
            ? 4
            : (constraints.maxWidth > 480 ? 2 : 2);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: constraints.maxWidth > 700 ? 1.25 : 1.3,
          ),
          itemCount: stats.length,
          itemBuilder: (context, i) => StatCard(
            label: stats[i].label,
            value: stats[i].value,
            change: stats[i].change,
            isPositive: stats[i].isPositive,
            icon: stats[i].icon,
            gradient: stats[i].gradient,
            subtitle: stats[i].subtitle,
          )
              .animate()
              .fadeIn(delay: Duration(milliseconds: 100 * i), duration: 500.ms)
              .slideY(begin: 0.1, end: 0),
        );
      },
    );
  }
}

class _StatData {
  final String label, value, change;
  final bool isPositive;
  final IconData icon;
  final Gradient gradient;
  final String? subtitle;
  const _StatData({
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
    required this.gradient,
    this.subtitle,
  });
}

// ============================================================
// CHARTS ROW
// ============================================================
class _WideChartRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: _ProductivityChart()),
        const SizedBox(width: 20),
        Expanded(flex: 2, child: _TaskDistributionCard()),
      ],
    );
  }
}

class _NarrowChartColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ProductivityChart(),
        const SizedBox(height: 20),
        _TaskDistributionCard(),
      ],
    );
  }
}

class _ProductivityChart extends StatelessWidget {
  final _data = const [
    32.0,
    45.0,
    38.0,
    52.0,
    61.0,
    55.0,
    48.0,
    70.0,
    65.0,
    78.0,
    72.0,
    88.0
  ];

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Team Productivity',
                      style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary)),
                  Text('Tasks completed per week',
                      style: GoogleFonts.outfit(
                          fontSize: 12, color: AppColors.textTertiary)),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Row(children: [
                      const Icon(Icons.trending_up,
                          size: 12, color: AppColors.success),
                      const SizedBox(width: 4),
                      Text('+18%',
                          style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.success)),
                    ]),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 140,
            child: CustomPaint(
              size: const Size(double.infinity, 140),
              painter: LineChartPainter(data: _data, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              'Jan',
              'Feb',
              'Mar',
              'Apr',
              'May',
              'Jun',
              'Jul',
              'Aug',
              'Sep',
              'Oct',
              'Nov',
              'Dec'
            ]
                .map((m) => Text(m,
                    style: GoogleFonts.outfit(
                        fontSize: 10, color: AppColors.textTertiary)))
                .toList(),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms, duration: 600.ms);
  }
}

class _TaskDistributionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Task Status',
              style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
          Text('Current sprint breakdown',
              style: GoogleFonts.outfit(
                  fontSize: 12, color: AppColors.textTertiary)),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const CustomPaint(
                    size: Size(120, 120),
                    painter: DonutChartPainter(
                      values: [42, 28, 18, 12],
                      colors: [
                        AppColors.success,
                        AppColors.primary,
                        AppColors.warning,
                        AppColors.textTertiary
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('138',
                          style: GoogleFonts.outfit(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary)),
                      Text('tasks',
                          style: GoogleFonts.outfit(
                              fontSize: 11, color: AppColors.textTertiary)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...[
            const _LegendItem(
                color: AppColors.success, label: 'Completed', count: '58'),
            const _LegendItem(
                color: AppColors.primary, label: 'In Progress', count: '39'),
            const _LegendItem(
                color: AppColors.warning, label: 'In Review', count: '25'),
            const _LegendItem(
                color: AppColors.textTertiary, label: 'Todo', count: '16'),
          ],
        ],
      ),
    ).animate().fadeIn(delay: 450.ms, duration: 600.ms);
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String count;
  const _LegendItem(
      {required this.color, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 10),
          Expanded(
              child: Text(label,
                  style: GoogleFonts.outfit(
                      fontSize: 12, color: AppColors.textSecondary))),
          Text(count,
              style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}

// ============================================================
// PROJECTS SECTION
// ============================================================
class _ProjectsSection extends StatelessWidget {
  final _projects = const [
    _ProjectData(
        'Atlas Platform', 'Q1 2025 • Redesign', 0.78, AppColors.primary, 5, 32),
    _ProjectData(
        'Mobile App v3', 'iOS & Android', 0.45, AppColors.purple, 4, 18),
    _ProjectData(
        'API Gateway', 'Backend Infra', 0.92, AppColors.success, 3, 12),
    _ProjectData(
        'Design System', 'UI Components', 0.60, AppColors.accent, 6, 24),
    _ProjectData(
        'Data Pipeline', 'Analytics Infra', 0.30, AppColors.warning, 2, 8),
    _ProjectData('Auth Service', 'Security', 0.55, AppColors.pink, 3, 15),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Active Projects', action: 'View all'),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth > 700
                ? 3
                : (constraints.maxWidth > 450 ? 2 : 1);
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.7,
              ),
              itemCount: _projects.length,
              itemBuilder: (context, i) => _ProjectCard(project: _projects[i])
                  .animate()
                  .fadeIn(
                      delay: Duration(milliseconds: 80 * i), duration: 500.ms),
            );
          },
        ),
      ],
    );
  }
}

class _ProjectData {
  final String name, subtitle;
  final double progress;
  final Color color;
  final int members, tasks;
  const _ProjectData(this.name, this.subtitle, this.progress, this.color,
      this.members, this.tasks);
}

class _ProjectCard extends StatefulWidget {
  final _ProjectData project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.bgCardHover : AppColors.bgCard,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
              color: _hovered
                  ? widget.project.color.withValues(alpha: 0.4)
                  : AppColors.border),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                      color: widget.project.color.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 4))
                ]
              : AppShadows.subtle,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: widget.project.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                        color: widget.project.color.withValues(alpha: 0.3)),
                  ),
                  child: Icon(Icons.folder_outlined,
                      size: 16, color: widget.project.color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.project.name,
                          style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                      Text(widget.project.subtitle,
                          style: GoogleFonts.outfit(
                              fontSize: 10, color: AppColors.textTertiary)),
                    ],
                  ),
                ),
                StatusBadge(
                    status: widget.project.progress > 0.8
                        ? 'In Review'
                        : 'In Progress'),
              ],
            ),
            const Spacer(),
            AppProgressBar(
                value: widget.project.progress,
                color: widget.project.color,
                height: 5),
            const SizedBox(height: 10),
            Row(
              children: [
                // Avatars
                SizedBox(
                  height: 20,
                  width: 50.0,
                  child: Stack(
                    children:
                        List.generate(widget.project.members.clamp(0, 3), (i) {
                      return Positioned(
                        left: i * 14.0,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: AppColors.projectColors[
                                (i + 2) % AppColors.projectColors.length],
                            borderRadius: BorderRadius.circular(10),
                            border:
                                Border.all(color: AppColors.bgCard, width: 1.5),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Text('${widget.project.members}',
                    style: GoogleFonts.outfit(
                        fontSize: 11, color: AppColors.textTertiary)),
                const Spacer(),
                const Icon(Icons.check_circle_outline,
                    size: 12, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text('${widget.project.tasks} tasks',
                    style: GoogleFonts.outfit(
                        fontSize: 11, color: AppColors.textTertiary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ACTIVITY SECTION
// ============================================================
class _ActivitySection extends StatelessWidget {
  final _activities = const [
    _ActivityData('Alex Morgan', 'completed', 'Auth flow redesign', '2m ago',
        AppColors.success, Icons.check_circle_outline),
    _ActivityData('Jordan Lee', 'commented on', 'API documentation', '15m ago',
        AppColors.accent, Icons.chat_bubble_outline),
    _ActivityData('Sam Rivera', 'created', 'Mobile onboarding task', '1h ago',
        AppColors.primary, Icons.add_circle_outline),
    _ActivityData('Casey Kim', 'moved', 'Database migration to Review',
        '2h ago', AppColors.warning, Icons.swap_horiz),
    _ActivityData('Taylor Swift', 'deployed', 'Staging environment v2.1',
        '3h ago', AppColors.purple, Icons.rocket_launch_outlined),
    _ActivityData('Morgan Chen', 'closed', 'Critical security issue', '5h ago',
        AppColors.error, Icons.do_not_disturb),
  ];

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Recent Activity', action: 'View all'),
          const SizedBox(height: 16),
          ...(_activities.asMap().entries.map((e) {
            return _ActivityItem(
                    data: e.value, isLast: e.key == _activities.length - 1)
                .animate()
                .fadeIn(
                    delay: Duration(milliseconds: 50 * e.key),
                    duration: 400.ms);
          })),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms, duration: 600.ms);
  }
}

class _ActivityData {
  final String user, action, target, time;
  final Color color;
  final IconData icon;
  const _ActivityData(
      this.user, this.action, this.target, this.time, this.color, this.icon);
}

class _ActivityItem extends StatelessWidget {
  final _ActivityData data;
  final bool isLast;
  const _ActivityItem({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: data.color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Icon(data.icon, size: 15, color: data.color),
            ),
            if (!isLast)
              Container(
                width: 1,
                height: 28,
                color: AppColors.border,
                margin: const EdgeInsets.symmetric(vertical: 4),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.outfit(fontSize: 13),
                    children: [
                      TextSpan(
                          text: data.user,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                      TextSpan(
                          text: ' ${data.action} ',
                          style:
                              const TextStyle(color: AppColors.textSecondary)),
                      TextSpan(
                          text: data.target,
                          style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary)),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(data.time,
                    style: GoogleFonts.outfit(
                        fontSize: 11, color: AppColors.textTertiary)),
                if (!isLast) const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// TEAM SUMMARY
// ============================================================
class _TeamSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final members = [
      ('Alex Morgan', AppColors.primary, true, 12),
      ('Jordan Lee', AppColors.purple, true, 8),
      ('Sam Rivera', AppColors.accent, false, 5),
      ('Casey Kim', AppColors.warning, true, 10),
      ('Taylor Swift', AppColors.success, true, 7),
    ];

    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Team Overview', action: 'Manage'),
          const SizedBox(height: 16),
          ...members.asMap().entries.map((e) {
            final (name, color, online, tasks) = e.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  UserAvatar(
                      name: name, color: color, size: 36, isOnline: online),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary)),
                        Text('$tasks active tasks',
                            style: GoogleFonts.outfit(
                                fontSize: 11, color: AppColors.textTertiary)),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.bgSurface,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Text('$tasks',
                        style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    ).animate().fadeIn(delay: 550.ms, duration: 600.ms);
  }
}
