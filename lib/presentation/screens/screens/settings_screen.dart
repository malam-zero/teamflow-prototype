import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teamflow/core/theme/app_theme.dart';
import 'package:teamflow/presentation/widgets/widgets/common_widgets.dart';
import 'package:teamflow/presentation/widgets/widgets/gradient_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _section = 0;
  final _sections = ['Profile', 'Preferences', 'Notifications', 'Security', 'Billing'];

  Widget _currentContent() {
    switch (_section) {
      case 0: return _ProfileSection();
      case 1: return _PreferencesSection();
      case 2: return _NotificationsSection();
      case 3: return _SecuritySection();
      case 4: return _BillingSection();
      default: return _ProfileSection();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          // Top bar
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: const BoxDecoration(color: AppColors.bgSurface, border: Border(bottom: BorderSide(color: AppColors.border))),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Settings', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary, letterSpacing: -0.3)),
                    Text('Manage your account and preferences', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SettingsSidebar(sections: _sections, selected: _section, onSelect: (i) => setState(() => _section = i)),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(32),
                          child: _currentContent().animate().fadeIn(duration: 300.ms),
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _MobileSectionTabs(sections: _sections, selected: _section, onSelect: (i) => setState(() => _section = i)),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: _currentContent(),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSidebar extends StatelessWidget {
  final List<String> sections;
  final int selected;
  final ValueChanged<int> onSelect;

  const _SettingsSidebar({required this.sections, required this.selected, required this.onSelect});

  final _icons = const [
    Icons.person_outline,
    Icons.palette_outlined,
    Icons.notifications_outlined,
    Icons.lock_outline,
    Icons.credit_card_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: double.infinity,
      decoration: const BoxDecoration(border: Border(right: BorderSide(color: AppColors.border))),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: sections.asMap().entries.map((e) {
          final sel = selected == e.key;
          return _SettingsNavItem(
            icon: _icons[e.key],
            label: e.value,
            isSelected: sel,
            onTap: () => onSelect(e.key),
          );
        }).toList(),
      ),
    );
  }
}

class _SettingsNavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _SettingsNavItem({required this.icon, required this.label, required this.isSelected, required this.onTap});

  @override
  State<_SettingsNavItem> createState() => _SettingsNavItemState();
}

class _SettingsNavItemState extends State<_SettingsNavItem> {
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
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: widget.isSelected ? AppColors.primary.withValues(alpha: 0.15) : (_hovered ? AppColors.bgCard : Colors.transparent),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: widget.isSelected ? AppColors.primary.withValues(alpha: 0.3) : Colors.transparent),
          ),
          child: Row(
            children: [
              Icon(widget.icon, size: 16, color: widget.isSelected ? AppColors.primaryLight : AppColors.textSecondary),
              const SizedBox(width: 10),
              Text(widget.label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w400, color: widget.isSelected ? AppColors.textPrimary : AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileSectionTabs extends StatelessWidget {
  final List<String> sections;
  final int selected;
  final ValueChanged<int> onSelect;
  const _MobileSectionTabs({required this.sections, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: sections.length,
        itemBuilder: (context, i) {
          final sel = selected == i;
          return GestureDetector(
            onTap: () => onSelect(i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(border: Border(bottom: BorderSide(color: sel ? AppColors.primary : Colors.transparent, width: 2))),
              child: Text(sections[i], style: GoogleFonts.outfit(fontSize: 13, fontWeight: sel ? FontWeight.w600 : FontWeight.w400, color: sel ? AppColors.primary : AppColors.textSecondary)),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// PROFILE SECTION
// ============================================================
class _ProfileSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'Profile', subtitle: 'Manage your personal information'),
        const SizedBox(height: 24),

        // Avatar section
        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              const UserAvatar(name: 'Alex Morgan', color: AppColors.primary, size: 72, isOnline: true),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alex Morgan', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    Text('alex.morgan@acmecorp.com', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textSecondary)),
                    const SizedBox(height: 10),
                    const AppChip(label: 'Admin', color: AppColors.primary, icon: Icons.verified_outlined),
                  ],
                ),
              ),
              GradientButton(label: 'Edit Photo', height: 38, onPressed: () {}, outlined: true, gradient: AppColors.primaryGradient),
            ],
          ),
        ),

        const SizedBox(height: 20),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Personal Information', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 20),
              const _SettingsField(label: 'Full Name', value: 'Alex Morgan', icon: Icons.person_outline),
              const SizedBox(height: 14),
              const _SettingsField(label: 'Email Address', value: 'alex.morgan@acmecorp.com', icon: Icons.email_outlined),
              const SizedBox(height: 14),
              const _SettingsField(label: 'Job Title', value: 'Engineering Lead', icon: Icons.work_outline),
              const SizedBox(height: 14),
              const _SettingsField(label: 'Timezone', value: 'UTC-5 (Eastern Time)', icon: Icons.schedule_outlined),
              const SizedBox(height: 20),
              GradientButton(label: 'Save Changes', height: 44, onPressed: () {}),
            ],
          ),
        ),
      ].animate(interval: 80.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
    );
  }
}

// ============================================================
// PREFERENCES SECTION
// ============================================================
class _PreferencesSection extends StatefulWidget {
  @override
  State<_PreferencesSection> createState() => _PreferencesSectionState();
}

class _PreferencesSectionState extends State<_PreferencesSection> {
  bool _darkMode = true;
  bool _compactMode = false;
  bool _animations = true;
  final String _language = 'English (US)';
  final String _dateFormat = 'MM/DD/YYYY';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'Preferences', subtitle: 'Customize your workspace experience'),
        const SizedBox(height: 24),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Appearance', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              _ToggleSetting(label: 'Dark Mode', subtitle: 'Use dark theme across the app', value: _darkMode, onChanged: (v) => setState(() => _darkMode = v)),
              const Divider(color: AppColors.border, height: 24),
              _ToggleSetting(label: 'Compact Mode', subtitle: 'Reduce spacing for more content', value: _compactMode, onChanged: (v) => setState(() => _compactMode = v)),
              const Divider(color: AppColors.border, height: 24),
              _ToggleSetting(label: 'Animations', subtitle: 'Enable smooth UI transitions', value: _animations, onChanged: (v) => setState(() => _animations = v)),
            ],
          ),
        ),

        const SizedBox(height: 16),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Regional Settings', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              _DropdownSetting(label: 'Language', value: _language, options: const ['English (US)', 'Spanish', 'French', 'German', 'Japanese']),
              const SizedBox(height: 14),
              _DropdownSetting(label: 'Date Format', value: _dateFormat, options: const ['MM/DD/YYYY', 'DD/MM/YYYY', 'YYYY-MM-DD']),
            ],
          ),
        ),
      ].animate(interval: 80.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
    );
  }
}

// ============================================================
// NOTIFICATIONS SECTION
// ============================================================
class _NotificationsSection extends StatefulWidget {
  @override
  State<_NotificationsSection> createState() => _NotificationsSectionState();
}

class _NotificationsSectionState extends State<_NotificationsSection> {
  final _settings = {
    'Task assigned to you': true,
    'Task deadline approaching': true,
    'Comment on your task': true,
    'Project status changed': false,
    'Team member invited': true,
    'Weekly digest email': false,
    'Sprint summary': true,
    'Security alerts': true,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'Notifications', subtitle: 'Choose what you want to be notified about'),
        const SizedBox(height: 24),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notification Preferences', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              Text('Control how and when you receive notifications', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textTertiary)),
              const SizedBox(height: 20),
              ..._settings.entries.indexed.map((e) => Column(
                children: [
                  _ToggleSetting(
                    label: e.$2.key,
                    value: e.$2.value,
                    onChanged: (v) => setState(() => _settings[e.$2.key] = v),
                  ),
                  if (e.$1 < _settings.length - 1)
                    const Divider(color: AppColors.border, height: 20),
                ],
              )),
            ],
          ),
        ),
      ].animate(interval: 80.ms).fadeIn(duration: 400.ms),
    );
  }
}

// ============================================================
// SECURITY SECTION
// ============================================================
class _SecuritySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'Security', subtitle: 'Keep your account safe and secure'),
        const SizedBox(height: 24),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Password', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              const _SettingsField(label: 'Current Password', value: '', icon: Icons.lock_outline, isPassword: true),
              const SizedBox(height: 14),
              const _SettingsField(label: 'New Password', value: '', icon: Icons.lock_outline, isPassword: true),
              const SizedBox(height: 14),
              const _SettingsField(label: 'Confirm New Password', value: '', icon: Icons.lock_outline, isPassword: true),
              const SizedBox(height: 20),
              GradientButton(label: 'Update Password', height: 44, onPressed: () {}),
            ],
          ),
        ),

        const SizedBox(height: 16),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Two-Factor Authentication', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      const SizedBox(height: 4),
                      Text('Add an extra layer of security to your account', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textTertiary)),
                    ],
                  )),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.warningBg, borderRadius: BorderRadius.circular(AppRadius.full), border: Border.all(color: AppColors.warning.withValues(alpha: 0.3))),
                    child: Text('Not Enabled', style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.warning)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GradientButton(label: 'Enable 2FA', height: 44, onPressed: () {}, gradient: AppColors.accentGradient),
            ],
          ),
        ),

        const SizedBox(height: 16),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Active Sessions', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              ...[
                ('MacBook Pro — San Francisco, CA', 'Active now', true),
                ('iPhone 15 Pro — San Francisco, CA', '2 hours ago', false),
                ('Chrome — Windows 11', '3 days ago', false),
              ].map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: AppColors.bgSurface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
                      child: Icon(s.$3 ? Icons.laptop : Icons.phone_iphone_outlined, size: 18, color: AppColors.textSecondary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.$1, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
                        Row(children: [
                          if (s.$3) Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.all(Radius.circular(3))), margin: const EdgeInsets.only(right: 5)),
                          Text(s.$2, style: GoogleFonts.outfit(fontSize: 11, color: s.$3 ? AppColors.success : AppColors.textTertiary)),
                        ]),
                      ],
                    )),
                    if (!s.$3)
                      GestureDetector(
                        child: Text('Revoke', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.error, fontWeight: FontWeight.w500)),
                      ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ].animate(interval: 80.ms).fadeIn(duration: 400.ms),
    );
  }
}

// ============================================================
// BILLING SECTION
// ============================================================
class _BillingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'Billing', subtitle: 'Manage your plan and payment methods'),
        const SizedBox(height: 24),

        // Current plan
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary.withValues(alpha: 0.15), AppColors.purple.withValues(alpha: 0.08)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(children: [
                      AppChip(label: 'Pro Plan', color: AppColors.primary),
                      SizedBox(width: 10),
                      AppChip(label: 'Active', color: AppColors.success),
                    ]),
                    const SizedBox(height: 12),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.outfit(),
                        children: [
                          TextSpan(text: '\$49', style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                          TextSpan(text: ' /month', style: GoogleFonts.outfit(fontSize: 15, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('Up to 25 members · Unlimited projects · Priority support', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
                    const SizedBox(height: 16),
                    Text('Renews on February 1, 2025', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textTertiary)),
                  ],
                ),
              ),
              Column(
                children: [
                  GradientButton(label: 'Upgrade', height: 40, onPressed: () {}, gradient: AppColors.primaryGradient),
                  const SizedBox(height: 8),
                  GradientButton(label: 'Manage', height: 40, onPressed: () {}, outlined: true, gradient: AppColors.primaryGradient),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        SurfaceCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Payment Method', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(color: AppColors.bgSurface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
                    child: Row(
                      children: [
                        const Icon(Icons.credit_card, size: 18, color: AppColors.primary),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Visa ending in 4242', style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            Text('Expires 08/2026', style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textTertiary)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(child: Text('Change', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500))),
                ],
              ),
            ],
          ),
        ),
      ].animate(interval: 80.ms).fadeIn(duration: 400.ms),
    );
  }
}

// ============================================================
// SHARED COMPONENTS
// ============================================================
class _SectionTitle extends StatelessWidget {
  final String title, subtitle;
  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary, letterSpacing: -0.5)),
        const SizedBox(height: 4),
        Text(subtitle, style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textSecondary)),
      ],
    );
  }
}

class _SettingsField extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final bool isPassword;
  const _SettingsField({required this.label, required this.value, required this.icon, this.isPassword = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary, letterSpacing: 0.3)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          obscureText: isPassword,
          style: GoogleFonts.outfit(fontSize: 14, color: AppColors.textPrimary),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 17),
            hintText: isPassword ? '••••••••' : null,
          ),
        ),
      ],
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleSetting({required this.label, this.subtitle, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
              if (subtitle != null)
                Text(subtitle!, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textTertiary)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withValues(alpha: 0.3),
          inactiveThumbColor: AppColors.textTertiary,
          inactiveTrackColor: AppColors.border,
        ),
      ],
    );
  }
}

class _DropdownSetting extends StatelessWidget {
  final String label, value;
  final List<String> options;
  const _DropdownSetting({required this.label, required this.value, required this.options});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: AppColors.bgSurface, borderRadius: BorderRadius.circular(AppRadius.md), border: Border.all(color: AppColors.border)),
          child: Row(
            children: [
              Text(value, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(width: 6),
              const Icon(Icons.expand_more, size: 14, color: AppColors.textTertiary),
            ],
          ),
        ),
      ],
    );
  }
}
