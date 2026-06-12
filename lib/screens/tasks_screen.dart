import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app_theme.dart';
import '../widgets/common_widgets.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  int _filterIndex = 0;
  bool _showDetail = false;
  _TaskData? _selectedTask;

  final _filters = ['All', 'My Tasks', 'High Priority', 'This Week', 'Blocked'];

  void _openTask(_TaskData task) => setState(() {
        _selectedTask = task;
        _showDetail = true;
      });
  void _closeDetail() => setState(() {
        _showDetail = false;
        _selectedTask = null;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text('New Task',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w600, color: Colors.white)),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _TaskTopBar(
                filterIndex: _filterIndex,
                filters: _filters,
                onFilter: (i) => setState(() => _filterIndex = i),
              ),
              Expanded(
                child: _KanbanBoard(onTaskTap: _openTask),
              ),
            ],
          ),
          if (_showDetail && _selectedTask != null)
            _TaskDetailOverlay(task: _selectedTask!, onClose: _closeDetail),
        ],
      ),
    );
  }
}

// ============================================================
// TOP BAR
// ============================================================
class _TaskTopBar extends StatelessWidget {
  final int filterIndex;
  final List<String> filters;
  final ValueChanged<int> onFilter;

  const _TaskTopBar(
      {required this.filterIndex,
      required this.filters,
      required this.onFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
      decoration: const BoxDecoration(
        color: AppColors.bgSurface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Task Board',
                      style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5)),
                  Text('Manage and track your sprint tasks',
                      style: GoogleFonts.outfit(
                          fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              const Spacer(),
              const Row(
                children: [
                  _IconBtn(icon: Icons.tune, label: 'Filter'),
                  SizedBox(width: 8),
                  _IconBtn(icon: Icons.group_outlined, label: 'Assignees'),
                  SizedBox(width: 8),
                  _IconBtn(icon: Icons.view_column_outlined, label: 'Group by'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.asMap().entries.map((e) {
                final selected = filterIndex == e.key;
                return GestureDetector(
                  onTap: () => onFilter(e.key),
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
                      border: selected
                          ? const Border(
                              bottom: BorderSide(
                                  color: AppColors.primary, width: 2))
                          : const Border(
                              bottom: BorderSide(
                                  color: Colors.transparent, width: 2)),
                    ),
                    child: Text(
                      e.value,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w400,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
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

class _IconBtn extends StatefulWidget {
  final IconData icon;
  final String label;
  const _IconBtn({required this.icon, required this.label});

  @override
  State<_IconBtn> createState() => _IconBtnState();
}

class _IconBtnState extends State<_IconBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.bgCard : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
              color: _hovered ? AppColors.border : Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(widget.icon, size: 15, color: AppColors.textSecondary),
            const SizedBox(width: 5),
            Text(widget.label,
                style: GoogleFonts.outfit(
                    fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// KANBAN BOARD
// ============================================================
class _KanbanBoard extends StatelessWidget {
  final ValueChanged<_TaskData> onTaskTap;
  const _KanbanBoard({required this.onTaskTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _KanbanColumn(
            status: 'Todo',
            color: AppColors.textTertiary,
            tasks: _todoTasks,
            onTaskTap: onTaskTap,
          ),
          const SizedBox(width: 16),
          _KanbanColumn(
            status: 'In Progress',
            color: AppColors.primary,
            tasks: _inProgressTasks,
            onTaskTap: onTaskTap,
          ),
          const SizedBox(width: 16),
          _KanbanColumn(
            status: 'In Review',
            color: AppColors.warning,
            tasks: _reviewTasks,
            onTaskTap: onTaskTap,
          ),
          const SizedBox(width: 16),
          _KanbanColumn(
            status: 'Done',
            color: AppColors.success,
            tasks: _doneTasks,
            onTaskTap: onTaskTap,
          ),
        ],
      ),
    );
  }
}

class _KanbanColumn extends StatelessWidget {
  final String status;
  final Color color;
  final List<_TaskData> tasks;
  final ValueChanged<_TaskData> onTaskTap;

  const _KanbanColumn({
    required this.status,
    required this.color,
    required this.tasks,
    required this.onTaskTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Column header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12), topRight: Radius.circular(12)),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: color, borderRadius: BorderRadius.circular(4))),
                const SizedBox(width: 10),
                Text(status,
                    style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary)),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text('${tasks.length}',
                      style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: color)),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.add, size: 16, color: AppColors.textTertiary),
              ],
            ),
          ),
          // Tasks
          Container(
            constraints: const BoxConstraints(minHeight: 200),
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
            decoration: BoxDecoration(
              color: AppColors.bgSurface.withValues(alpha: 0.5),
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12)),
              border: const Border(
                left: BorderSide(color: AppColors.border),
                right: BorderSide(color: AppColors.border),
                bottom: BorderSide(color: AppColors.border),
              ),
            ),
            child: Column(
              children: tasks
                  .asMap()
                  .entries
                  .map(
                    (e) => _TaskCard(
                            task: e.value, onTap: () => onTaskTap(e.value))
                        .animate()
                        .fadeIn(
                            delay: Duration(milliseconds: 50 * e.key),
                            duration: 400.ms)
                        .slideY(begin: 0.05, end: 0),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatefulWidget {
  final _TaskData task;
  final VoidCallback onTap;
  const _TaskCard({required this.task, required this.onTap});

  @override
  State<_TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<_TaskCard> {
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
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.bgCardHover : AppColors.bgCard,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: _hovered ? AppColors.borderLight : AppColors.border,
              width: 1,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4))
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (widget.task.project != null)
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: widget.task.projectColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Text(widget.task.project!,
                          style: GoogleFonts.outfit(
                              fontSize: 10,
                              color: widget.task.projectColor,
                              fontWeight: FontWeight.w500)),
                    ),
                  const Spacer(),
                  PriorityBadge(priority: widget.task.priority),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.task.title,
                style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.4),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (widget.task.description != null) ...[
                const SizedBox(height: 5),
                Text(widget.task.description!,
                    style: GoogleFonts.outfit(
                        fontSize: 11,
                        color: AppColors.textTertiary,
                        height: 1.4),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  if (widget.task.dueDate != null) ...[
                    const Icon(Icons.calendar_today_outlined,
                        size: 11, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text(widget.task.dueDate!,
                        style: GoogleFonts.outfit(
                            fontSize: 10, color: AppColors.textTertiary)),
                    const SizedBox(width: 10),
                  ],
                  if (widget.task.commentCount != null) ...[
                    const Icon(Icons.chat_bubble_outline,
                        size: 11, color: AppColors.textTertiary),
                    const SizedBox(width: 3),
                    Text('${widget.task.commentCount}',
                        style: GoogleFonts.outfit(
                            fontSize: 10, color: AppColors.textTertiary)),
                    const SizedBox(width: 10),
                  ],
                  if (widget.task.attachments != null) ...[
                    const Icon(Icons.attach_file,
                        size: 11, color: AppColors.textTertiary),
                    const SizedBox(width: 3),
                    Text('${widget.task.attachments}',
                        style: GoogleFonts.outfit(
                            fontSize: 10, color: AppColors.textTertiary)),
                  ],
                  const Spacer(),
                  UserAvatar(
                      name: widget.task.assignee,
                      color: widget.task.assigneeColor,
                      size: 22),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// TASK DETAIL OVERLAY
// ============================================================
class _TaskDetailOverlay extends StatelessWidget {
  final _TaskData task;
  final VoidCallback onClose;

  const _TaskDetailOverlay({required this.task, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClose,
      child: Container(
        color: Colors.black.withValues(alpha: 0.5),
        child: Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 500,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.bgSurface,
                border: Border(left: BorderSide(color: AppColors.border)),
              ),
              child: _TaskDetailPanel(task: task, onClose: onClose),
            ).animate().slideX(
                begin: 1, end: 0, duration: 300.ms, curve: Curves.easeOut),
          ),
        ),
      ).animate().fadeIn(duration: 200.ms),
    );
  }
}

class _TaskDetailPanel extends StatefulWidget {
  final _TaskData task;
  final VoidCallback onClose;
  const _TaskDetailPanel({required this.task, required this.onClose});

  @override
  State<_TaskDetailPanel> createState() => _TaskDetailPanelState();
}

class _TaskDetailPanelState extends State<_TaskDetailPanel> {
  String _status = 'In Progress';
  final _commentCtrl = TextEditingController();

  final _statusOptions = ['Todo', 'In Progress', 'In Review', 'Done'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border))),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                          color: widget.task.projectColor,
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    const SizedBox(width: 8),
                    Text(widget.task.project ?? 'Task Detail',
                        style: GoogleFonts.outfit(
                            fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: widget.onClose,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      color: AppColors.bgCard,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border)),
                  child: const Icon(Icons.close,
                      size: 16, color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(widget.task.title,
                    style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        letterSpacing: -0.3)),
                const SizedBox(height: 16),

                // Status & Priority row
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MetaChip(
                        label: 'Status',
                        value: _status,
                        color: AppColors.primary,
                        onTap: () => _showStatusPicker(context)),
                    _MetaChip(
                        label: 'Priority',
                        value: widget.task.priority,
                        color: _priorityColor(widget.task.priority)),
                    _MetaChip(
                        label: 'Assignee',
                        value: widget.task.assignee,
                        color: widget.task.assigneeColor),
                    if (widget.task.dueDate != null)
                      _MetaChip(
                          label: 'Due',
                          value: widget.task.dueDate!,
                          color: AppColors.textTertiary),
                  ],
                ),

                const SizedBox(height: 20),
                const Divider(color: AppColors.border),
                const SizedBox(height: 16),

                // Description
                Text('Description',
                    style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Text(
                  widget.task.description ??
                      'No description provided. Click to add a description...',
                  style: GoogleFonts.outfit(
                      fontSize: 14, color: AppColors.textPrimary, height: 1.6),
                ),

                const SizedBox(height: 20),

                // Tags
                Text('Tags',
                    style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                const Wrap(spacing: 8, runSpacing: 8, children: [
                  AppChip(label: 'Frontend', color: AppColors.primary),
                  AppChip(label: 'Design', color: AppColors.purple),
                  AppChip(label: 'Sprint 4', color: AppColors.accent),
                ]),

                const SizedBox(height: 20),
                const Divider(color: AppColors.border),
                const SizedBox(height: 16),

                // Attachments
                Text('Attachments',
                    style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary)),
                const SizedBox(height: 10),
                ...['figma-mockup.fig', 'requirements.pdf', 'screenshot.png']
                    .map(
                  (f) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                        color: AppColors.bgCard,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.border)),
                    child: Row(
                      children: [
                        const Icon(Icons.attach_file,
                            size: 15, color: AppColors.textTertiary),
                        const SizedBox(width: 8),
                        Text(f,
                            style: GoogleFonts.outfit(
                                fontSize: 12, color: AppColors.textPrimary)),
                        const Spacer(),
                        const Icon(Icons.download_outlined,
                            size: 15, color: AppColors.textTertiary),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                const Divider(color: AppColors.border),
                const SizedBox(height: 16),

                // Activity
                Text('Activity',
                    style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary)),
                const SizedBox(height: 12),
                ...[
                  (
                    'Alex Morgan',
                    'created this task',
                    '3 days ago',
                    AppColors.primary
                  ),
                  (
                    'Jordan Lee',
                    'moved to In Progress',
                    '2 days ago',
                    AppColors.accent
                  ),
                  (
                    'Sam Rivera',
                    'added a comment',
                    '1 day ago',
                    AppColors.purple
                  ),
                ].map((a) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UserAvatar(name: a.$1, color: a.$4, size: 28),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: GoogleFonts.outfit(fontSize: 12),
                                    children: [
                                      TextSpan(
                                          text: a.$1,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.textPrimary)),
                                      TextSpan(
                                          text: ' ${a.$2}',
                                          style: const TextStyle(
                                              color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ),
                                Text(a.$3,
                                    style: GoogleFonts.outfit(
                                        fontSize: 10,
                                        color: AppColors.textTertiary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),

                // Comment input
                const SizedBox(height: 8),
                Row(
                  children: [
                    const UserAvatar(
                        name: 'Alex Morgan',
                        color: AppColors.primary,
                        size: 32),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _commentCtrl,
                        style: GoogleFonts.outfit(
                            fontSize: 13, color: AppColors.textPrimary),
                        decoration: const InputDecoration(
                          hintText: 'Add a comment...',
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(10)),
                      child:
                          const Icon(Icons.send, size: 15, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Color _priorityColor(String p) {
    switch (p.toLowerCase()) {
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

  void _showStatusPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Update Status',
                style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            ..._statusOptions.map((s) => GestureDetector(
                  onTap: () {
                    setState(() => _status = s);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: _status == s
                          ? AppColors.primary.withValues(alpha: 0.15)
                          : AppColors.bgSurface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: _status == s
                              ? AppColors.primary.withValues(alpha: 0.4)
                              : AppColors.border),
                    ),
                    child: Text(s,
                        style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: _status == s
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w500)),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final VoidCallback? onTap;

  const _MetaChip(
      {required this.label,
      required this.value,
      required this.color,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.outfit(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textTertiary,
                    letterSpacing: 0.5)),
            const SizedBox(height: 3),
            Text(value,
                style: GoogleFonts.outfit(
                    fontSize: 12, fontWeight: FontWeight.w600, color: color)),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// TASK DATA
// ============================================================
class _TaskData {
  final String title;
  final String? description;
  final String priority;
  final String assignee;
  final Color assigneeColor;
  final String? project;
  final Color projectColor;
  final String? dueDate;
  final int? commentCount;
  final int? attachments;

  const _TaskData({
    required this.title,
    this.description,
    required this.priority,
    required this.assignee,
    required this.assigneeColor,
    this.project,
    this.projectColor = AppColors.primary,
    this.dueDate,
    this.commentCount,
    this.attachments,
  });
}

// Mock data
const _todoTasks = [
  _TaskData(
      title: 'Design onboarding illustration set',
      description: 'Create 6 illustrations for the onboarding flow in Figma.',
      priority: 'High',
      assignee: 'Jordan Lee',
      assigneeColor: AppColors.purple,
      project: 'Atlas',
      projectColor: AppColors.primary,
      dueDate: 'Jan 20',
      commentCount: 3),
  _TaskData(
      title: 'Write API documentation for auth endpoints',
      priority: 'Medium',
      assignee: 'Sam Rivera',
      assigneeColor: AppColors.accent,
      project: 'API',
      projectColor: AppColors.accent,
      dueDate: 'Jan 22',
      commentCount: 1,
      attachments: 2),
  _TaskData(
      title: 'Set up CI/CD pipeline for staging',
      priority: 'High',
      assignee: 'Alex Morgan',
      assigneeColor: AppColors.primary,
      project: 'Infra',
      projectColor: AppColors.warning),
  _TaskData(
      title: 'Conduct user interviews for v3',
      description: 'Schedule and conduct 5 user interviews to gather feedback.',
      priority: 'Low',
      assignee: 'Casey Kim',
      assigneeColor: AppColors.warning,
      project: 'Mobile',
      projectColor: AppColors.purple,
      dueDate: 'Jan 28'),
];

const _inProgressTasks = [
  _TaskData(
      title: 'Implement dark mode theme system',
      description:
          'Build the complete dark/light theme toggle with persistent preferences.',
      priority: 'High',
      assignee: 'Alex Morgan',
      assigneeColor: AppColors.primary,
      project: 'Atlas',
      projectColor: AppColors.primary,
      dueDate: 'Jan 18',
      commentCount: 7,
      attachments: 1),
  _TaskData(
      title: 'Optimize database query performance',
      description: 'Reduce response times for large data set queries by 40%.',
      priority: 'Urgent',
      assignee: 'Sam Rivera',
      assigneeColor: AppColors.accent,
      project: 'API',
      projectColor: AppColors.accent,
      dueDate: 'Jan 17',
      commentCount: 4),
  _TaskData(
      title: 'Build notification system',
      priority: 'Medium',
      assignee: 'Taylor Swift',
      assigneeColor: AppColors.success,
      project: 'Mobile',
      projectColor: AppColors.purple,
      dueDate: 'Jan 24'),
];

const _reviewTasks = [
  _TaskData(
      title: 'Redesign dashboard analytics cards',
      description:
          'Modernize the stats cards with new visual hierarchy and charts.',
      priority: 'High',
      assignee: 'Jordan Lee',
      assigneeColor: AppColors.purple,
      project: 'Design',
      projectColor: AppColors.pink,
      dueDate: 'Jan 16',
      commentCount: 12,
      attachments: 4),
  _TaskData(
      title: 'Refactor authentication service',
      priority: 'Medium',
      assignee: 'Morgan Chen',
      assigneeColor: AppColors.error,
      project: 'Auth',
      projectColor: AppColors.error,
      dueDate: 'Jan 19',
      commentCount: 5),
];

const _doneTasks = [
  _TaskData(
      title: 'Set up project repository structure',
      priority: 'Medium',
      assignee: 'Alex Morgan',
      assigneeColor: AppColors.primary,
      project: 'Infra',
      projectColor: AppColors.warning,
      commentCount: 2),
  _TaskData(
      title: 'Design system color tokens',
      description: 'Define the complete color palette with semantic tokens.',
      priority: 'High',
      assignee: 'Jordan Lee',
      assigneeColor: AppColors.purple,
      project: 'Design',
      projectColor: AppColors.pink,
      attachments: 3),
  _TaskData(
      title: 'User research synthesis report',
      priority: 'Low',
      assignee: 'Casey Kim',
      assigneeColor: AppColors.warning,
      project: 'Research',
      projectColor: AppColors.accent,
      commentCount: 8,
      attachments: 2),
];
