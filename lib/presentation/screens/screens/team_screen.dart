import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';
import 'package:teamflow/presentation/widgets/widgets/app_searchbar.dart';
import 'package:teamflow/presentation/widgets/widgets/common_widgets.dart';
import 'package:teamflow/presentation/widgets/widgets/gradient_button.dart';

class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  String _filter = 'All';
  final _filters = ['All', 'Online', 'Engineering', 'Design', 'Product'];

  @override
  Widget build(BuildContext context) {
    final filtered = _filter == 'All' || _filter == 'Online'
        ? _members
            .where((m) => _filter == 'Online' ? m.isOnline : true)
            .toList()
        : _members.where((m) => m.department == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _TeamTopBar(
            filter: _filter,
            filters: _filters,
            onFilter: (f) => setState(() => _filter = f),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats row
                  _TeamStatsRow().animate().fadeIn(duration: 500.ms),
                  const SizedBox(height: 28),

                  // Section
                  Row(
                    children: [
                      Text('${filtered.length} Members',
                          style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                      const Spacer(),
                      GradientButton(
                        label: 'Invite Member',
                        icon: Icons.person_add_outlined,
                        height: 38,
                        borderRadius: AppRadius.md,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Member grid
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth > 900
                          ? 4
                          : (constraints.maxWidth > 600
                              ? 3
                              : (constraints.maxWidth > 400 ? 2 : 1));
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) =>
                            _MemberCard(member: filtered[i])
                                .animate()
                                .fadeIn(
                                    delay: Duration(milliseconds: 60 * i),
                                    duration: 400.ms)
                                .slideY(begin: 0.08, end: 0),
                      );
                    },
                  ),
                ],
              ),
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
class _TeamTopBar extends StatelessWidget {
  final String filter;
  final List<String> filters;
  final ValueChanged<String> onFilter;

  const _TeamTopBar(
      {required this.filter, required this.filters, required this.onFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      decoration: const BoxDecoration(
          color: AppColors.bgSurface,
          border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Team',
                      style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5)),
                  Text('Manage your workspace members',
                      style: GoogleFonts.outfit(
                          fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              const Spacer(),
              const AppSearchBar(),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((f) {
                final selected = filter == f;
                return GestureDetector(
                  onTap: () => onFilter(f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary.withValues(alpha: 0.15)
                          : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)),
                      border: Border(
                          bottom: BorderSide(
                              color: selected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 2)),
                    ),
                    child: Text(
                      f,
                      style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w400,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textSecondary),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TEAM STATS
// ============================================================
class _TeamStatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stats = [
      const _Stat('18', 'Total Members', Icons.group_outlined,
          AppColors.primaryGradient),
      const _Stat(
          '14', 'Online Now', Icons.circle_outlined, AppColors.successGradient),
      const _Stat('4', 'Departments', Icons.business_outlined,
          AppColors.accentGradient),
      const _Stat(
          '98%', 'Satisfaction', Icons.star_outline, AppColors.purpleGradient),
    ];
    return Row(
      children: stats.asMap().entries.map((e) {
        final stat = e.value;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: e.key < stats.length - 1 ? 12 : 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border)),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      gradient: stat.gradient,
                      borderRadius: BorderRadius.circular(10)),
                  child: Icon(stat.icon, size: 17, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(stat.value,
                          style: GoogleFonts.outfit(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              letterSpacing: -0.5)),
                      Text(stat.label,
                          style: GoogleFonts.outfit(
                              fontSize: 10, color: AppColors.textTertiary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _Stat {
  final String value, label;
  final IconData icon;
  final Gradient gradient;
  const _Stat(this.value, this.label, this.icon, this.gradient);
}

// ============================================================
// MEMBER CARD
// ============================================================
class _MemberCard extends StatefulWidget {
  final _MemberData member;
  const _MemberCard({required this.member});

  @override
  State<_MemberCard> createState() => _MemberCardState();
}

class _MemberCardState extends State<_MemberCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.bgCardHover : AppColors.bgCard,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
              color: _hovered
                  ? widget.member.color.withValues(alpha: 0.4)
                  : AppColors.border),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                      color: widget.member.color.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 6))
                ]
              : AppShadows.subtle,
        ),
        child: Column(
          children: [
            // Top gradient banner
            Container(
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.member.color.withValues(alpha: 0.3),
                    widget.member.color.withValues(alpha: 0.05)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.xl),
                    topRight: Radius.circular(AppRadius.xl)),
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  children: [
                    // Avatar (overlapping the banner)
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: UserAvatar(
                          name: widget.member.name,
                          color: widget.member.color,
                          size: 52,
                          isOnline: widget.member.isOnline),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -16),
                      child: Column(
                        children: [
                          Text(widget.member.name,
                              style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary),
                              textAlign: TextAlign.center),
                          const SizedBox(height: 3),
                          Text(widget.member.role,
                              style: GoogleFonts.outfit(
                                  fontSize: 11, color: AppColors.textSecondary),
                              textAlign: TextAlign.center),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _RoleBadge(
                                  department: widget.member.department,
                                  color: widget.member.color),
                              const SizedBox(width: 6),
                              _OnlineBadge(isOnline: widget.member.isOnline),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // Stats
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _MiniStat(
                            label: 'Tasks', value: '${widget.member.tasks}'),
                        Container(
                            width: 1,
                            height: 24,
                            color: AppColors.border,
                            margin: const EdgeInsets.symmetric(horizontal: 12)),
                        _MiniStat(
                            label: 'Projects',
                            value: '${widget.member.projects}'),
                        Container(
                            width: 1,
                            height: 24,
                            color: AppColors.border,
                            margin: const EdgeInsets.symmetric(horizontal: 12)),
                        _MiniStat(
                            label: 'Done', value: '${widget.member.done}%'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: _OutlinedBtn(
                              label: 'Message',
                              icon: Icons.chat_bubble_outline,
                              onTap: () {}),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _OutlinedBtn(
                              label: 'Profile',
                              icon: Icons.person_outline,
                              onTap: () {}),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String department;
  final Color color;
  const _RoleBadge({required this.department, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.full)),
      child: Text(department,
          style: GoogleFonts.outfit(
              fontSize: 10, fontWeight: FontWeight.w600, color: color)),
    );
  }
}

class _OnlineBadge extends StatelessWidget {
  final bool isOnline;
  const _OnlineBadge({required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: (isOnline ? AppColors.success : AppColors.textTertiary)
            .withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: isOnline ? AppColors.success : AppColors.textTertiary,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            isOnline ? 'Online' : 'Away',
            style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: isOnline ? AppColors.success : AppColors.textTertiary),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label, value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        Text(label,
            style: GoogleFonts.outfit(
                fontSize: 10, color: AppColors.textTertiary)),
      ],
    );
  }
}

class _OutlinedBtn extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _OutlinedBtn(
      {required this.label, required this.icon, required this.onTap});

  @override
  State<_OutlinedBtn> createState() => _OutlinedBtnState();
}

class _OutlinedBtnState extends State<_OutlinedBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.bgSurface : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(
                color: _hovered ? AppColors.borderLight : AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 13, color: AppColors.textSecondary),
              const SizedBox(width: 5),
              Text(widget.label,
                  style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// MOCK DATA
// ============================================================
class _MemberData {
  final String name, role, department;
  final Color color;
  final bool isOnline;
  final int tasks, projects, done;
  const _MemberData({
    required this.name,
    required this.role,
    required this.department,
    required this.color,
    required this.isOnline,
    required this.tasks,
    required this.projects,
    required this.done,
  });
}

const _members = [
  _MemberData(
      name: 'Alex Morgan',
      role: 'Engineering Lead',
      department: 'Engineering',
      color: AppColors.primary,
      isOnline: true,
      tasks: 24,
      projects: 6,
      done: 92),
  _MemberData(
      name: 'Jordan Lee',
      role: 'Senior Designer',
      department: 'Design',
      color: AppColors.purple,
      isOnline: true,
      tasks: 18,
      projects: 4,
      done: 88),
  _MemberData(
      name: 'Sam Rivera',
      role: 'Backend Engineer',
      department: 'Engineering',
      color: AppColors.accent,
      isOnline: false,
      tasks: 15,
      projects: 3,
      done: 85),
  _MemberData(
      name: 'Casey Kim',
      role: 'Product Manager',
      department: 'Product',
      color: AppColors.warning,
      isOnline: true,
      tasks: 32,
      projects: 8,
      done: 79),
  _MemberData(
      name: 'Taylor Swift',
      role: 'Frontend Engineer',
      department: 'Engineering',
      color: AppColors.success,
      isOnline: true,
      tasks: 20,
      projects: 5,
      done: 90),
  _MemberData(
      name: 'Morgan Chen',
      role: 'UI/UX Designer',
      department: 'Design',
      color: AppColors.pink,
      isOnline: false,
      tasks: 14,
      projects: 4,
      done: 86),
  _MemberData(
      name: 'Riley Davis',
      role: 'DevOps Engineer',
      department: 'Engineering',
      color: AppColors.secondary,
      isOnline: true,
      tasks: 11,
      projects: 5,
      done: 94),
  _MemberData(
      name: 'Quinn Brown',
      role: 'Product Designer',
      department: 'Design',
      color: Color(0xFFF97316),
      isOnline: true,
      tasks: 16,
      projects: 3,
      done: 82),
  _MemberData(
      name: 'Avery Wilson',
      role: 'Full Stack Developer',
      department: 'Engineering',
      color: Color(0xFF14B8A6),
      isOnline: false,
      tasks: 22,
      projects: 6,
      done: 88),
];
