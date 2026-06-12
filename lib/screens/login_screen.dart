import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app_theme.dart';
import '../widgets/common_widgets.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _rememberMe = false;
  bool _obscurePass = true;
  bool _isLoading = false;
  late AnimationController _bgAnimCtrl;

  @override
  void initState() {
    super.initState();
    _bgAnimCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 12))
          ..repeat();
  }

  @override
  void dispose() {
    _bgAnimCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _login() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => const MainShell(),
          transitionsBuilder: (_, animation, __, child) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Animated background
          Positioned.fill(child: _AnimatedBackground(controller: _bgAnimCtrl)),

          // Content
          isDesktop
              ? Row(children: [
                  Expanded(flex: 5, child: _LeftPanel()),
                  Expanded(
                      flex: 4,
                      child: _RightPanel(
                        emailCtrl: _emailCtrl,
                        passCtrl: _passCtrl,
                        rememberMe: _rememberMe,
                        obscurePass: _obscurePass,
                        isLoading: _isLoading,
                        onRememberMe: (v) =>
                            setState(() => _rememberMe = v ?? false),
                        onToggleObscure: () =>
                            setState(() => _obscurePass = !_obscurePass),
                        onLogin: _login,
                      )),
                ])
              : _MobileLogin(
                  emailCtrl: _emailCtrl,
                  passCtrl: _passCtrl,
                  rememberMe: _rememberMe,
                  obscurePass: _obscurePass,
                  isLoading: _isLoading,
                  onRememberMe: (v) => setState(() => _rememberMe = v ?? false),
                  onToggleObscure: () =>
                      setState(() => _obscurePass = !_obscurePass),
                  onLogin: _login,
                ),
        ],
      ),
    );
  }
}

// ============================================================
// ANIMATED BG
// ============================================================
class _AnimatedBackground extends StatelessWidget {
  final AnimationController controller;
  const _AnimatedBackground({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = controller.value;
        return CustomPaint(
          painter: _BgPainter(t),
        );
      },
    );
  }
}

class _BgPainter extends CustomPainter {
  final double t;
  const _BgPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    // Base background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = AppColors.bg,
    );

    final orbs = [
      (
        0.15 + math.sin(t * 2 * math.pi) * 0.05,
        0.3 + math.cos(t * 2 * math.pi) * 0.04,
        220.0,
        AppColors.primary
      ),
      (
        0.6 + math.cos(t * 2 * math.pi * 0.7) * 0.06,
        0.15 + math.sin(t * 2 * math.pi * 0.7) * 0.05,
        180.0,
        AppColors.purple
      ),
      (
        0.25 + math.sin(t * 2 * math.pi * 1.2) * 0.04,
        0.7 + math.cos(t * 2 * math.pi * 1.2) * 0.06,
        150.0,
        AppColors.accent
      ),
      (
        0.75 + math.cos(t * 2 * math.pi * 0.9) * 0.05,
        0.6 + math.sin(t * 2 * math.pi * 0.9) * 0.04,
        160.0,
        AppColors.secondary
      ),
    ];

    for (final orb in orbs) {
      final x = orb.$1;
      final y = orb.$2;
      final r = orb.$3;
      final color = orb.$4;

      canvas.drawCircle(
        Offset(size.width * x, size.height * y),
        r,
        Paint()
          ..color = color.withValues(alpha: 0.07)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BgPainter old) => old.t != t;
}

// ============================================================
// LEFT PANEL
// ============================================================
class _LeftPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.all(60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          _Logo()
              .animate()
              .fadeIn(duration: 600.ms)
              .slideX(begin: -0.1, end: 0),

          const Spacer(),

          // Headline
          Text(
            'Ship faster.\nWork smarter.',
            style: GoogleFonts.outfit(
              fontSize: 52,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              height: 1.1,
              letterSpacing: -2,
            ),
          )
              .animate()
              .fadeIn(delay: 200.ms, duration: 700.ms)
              .slideY(begin: 0.15, end: 0),

          const SizedBox(height: 20),

          Text(
            'TeamFlow brings your projects, tasks, and\nteam together in one elegant workspace.',
            style: GoogleFonts.outfit(
              fontSize: 17,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ).animate().fadeIn(delay: 350.ms, duration: 700.ms),

          const SizedBox(height: 48),

          // Feature pills
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              const _FeaturePill(icon: Icons.bolt, label: 'Real-time sync'),
              const _FeaturePill(
                  icon: Icons.group_outlined, label: 'Team collaboration'),
              const _FeaturePill(
                  icon: Icons.analytics_outlined, label: 'Smart analytics'),
              const _FeaturePill(
                  icon: Icons.security_outlined, label: 'SOC2 compliant'),
            ]
                .indexed
                .map((e) => e.$2.animate().fadeIn(
                    delay: Duration(milliseconds: 500 + e.$1 * 80),
                    duration: 500.ms))
                .toList(),
          ),

          const SizedBox(height: 60),

          // Social proof
          Row(
            children: [
              // Stacked avatars
              SizedBox(
                width: 90,
                height: 32,
                child: Stack(
                  children: [
                    for (int i = 0; i < 4; i++)
                      Positioned(
                        left: i * 20.0,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.projectColors[i],
                                AppColors.projectColors[i + 1]
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.bg, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '20,000+ teams',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'trust TeamFlow worldwide',
                    style: GoogleFonts.outfit(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ],
          ).animate().fadeIn(delay: 800.ms, duration: 600.ms),

          const Spacer(),
        ],
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeaturePill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bgCard.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 7),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 4)),
            ],
          ),
          child: const Icon(Icons.bolt, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Text(
          'TeamFlow',
          style: GoogleFonts.outfit(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// RIGHT PANEL (Login Form)
// ============================================================
class _RightPanel extends StatelessWidget {
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool rememberMe;
  final bool obscurePass;
  final bool isLoading;
  final ValueChanged<bool?> onRememberMe;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const _RightPanel({
    required this.emailCtrl,
    required this.passCtrl,
    required this.rememberMe,
    required this.obscurePass,
    required this.isLoading,
    required this.onRememberMe,
    required this.onToggleObscure,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
            left: BorderSide(color: AppColors.border.withValues(alpha: 0.5))),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(48),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: _LoginCard(
              emailCtrl: emailCtrl,
              passCtrl: passCtrl,
              rememberMe: rememberMe,
              obscurePass: obscurePass,
              isLoading: isLoading,
              onRememberMe: onRememberMe,
              onToggleObscure: onToggleObscure,
              onLogin: onLogin,
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileLogin extends StatelessWidget {
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool rememberMe;
  final bool obscurePass;
  final bool isLoading;
  final ValueChanged<bool?> onRememberMe;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const _MobileLogin({
    required this.emailCtrl,
    required this.passCtrl,
    required this.rememberMe,
    required this.obscurePass,
    required this.isLoading,
    required this.onRememberMe,
    required this.onToggleObscure,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _Logo().animate().fadeIn(duration: 500.ms),
            const SizedBox(height: 32),
            _LoginCard(
              emailCtrl: emailCtrl,
              passCtrl: passCtrl,
              rememberMe: rememberMe,
              obscurePass: obscurePass,
              isLoading: isLoading,
              onRememberMe: onRememberMe,
              onToggleObscure: onToggleObscure,
              onLogin: onLogin,
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginCard extends StatelessWidget {
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool rememberMe;
  final bool obscurePass;
  final bool isLoading;
  final ValueChanged<bool?> onRememberMe;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const _LoginCard({
    required this.emailCtrl,
    required this.passCtrl,
    required this.rememberMe,
    required this.obscurePass,
    required this.isLoading,
    required this.onRememberMe,
    required this.onToggleObscure,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xxl),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.07),
                Colors.white.withValues(alpha: 0.02),
              ],
            ),
            borderRadius: BorderRadius.circular(AppRadius.xxl),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back',
                style: GoogleFonts.outfit(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Sign in to your workspace',
                style: GoogleFonts.outfit(
                    fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 28),

              // Social logins
              Row(
                children: [
                  Expanded(
                    child: _SocialButton(
                      icon: '🔷',
                      label: 'Google',
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SocialButton(
                      icon: '⬛',
                      label: 'GitHub',
                      onTap: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Divider
              Row(
                children: [
                  const Expanded(child: Divider(color: AppColors.border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'or continue with email',
                      style: GoogleFonts.outfit(
                          fontSize: 11, color: AppColors.textTertiary),
                    ),
                  ),
                  const Expanded(child: Divider(color: AppColors.border)),
                ],
              ),

              const SizedBox(height: 20),

              // Email field
              const _FieldLabel(label: 'Email address'),
              const SizedBox(height: 6),
              TextField(
                controller: emailCtrl,
                style: GoogleFonts.outfit(
                    fontSize: 14, color: AppColors.textPrimary),
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'you@company.com',
                  prefixIcon: Icon(Icons.email_outlined, size: 18),
                ),
              ),

              const SizedBox(height: 16),

              // Password field
              const _FieldLabel(label: 'Password'),
              const SizedBox(height: 6),
              TextField(
                controller: passCtrl,
                obscureText: obscurePass,
                style: GoogleFonts.outfit(
                    fontSize: 14, color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outline, size: 18),
                  suffixIcon: GestureDetector(
                    onTap: onToggleObscure,
                    child: Icon(
                      obscurePass
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 18,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Remember me + Forgot
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: Checkbox(
                          value: rememberMe,
                          onChanged: onRememberMe,
                          side: const BorderSide(color: AppColors.border),
                          fillColor: WidgetStateProperty.resolveWith(
                            (states) => states.contains(WidgetState.selected)
                                ? AppColors.primary
                                : Colors.transparent,
                          ),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Remember me',
                        style: GoogleFonts.outfit(
                            fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                  Text(
                    'Forgot password?',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Sign in button
              SizedBox(
                width: double.infinity,
                child: GradientButton(
                  label: 'Sign in to TeamFlow',
                  onPressed: onLogin,
                  isLoading: isLoading,
                  height: 50,
                  borderRadius: AppRadius.md,
                ),
              ),

              const SizedBox(height: 20),

              // Sign up
              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.outfit(
                        fontSize: 13, color: AppColors.textSecondary),
                    children: [
                      const TextSpan(text: 'No account? '),
                      TextSpan(
                        text: 'Create workspace →',
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 700.ms)
        .slideY(begin: 0.08, end: 0);
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.outfit(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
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
          height: 44,
          decoration: BoxDecoration(
            color: _hovered ? AppColors.bgCardHover : AppColors.bgCard,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
                color: _hovered ? AppColors.borderLight : AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(widget.icon, style: const TextStyle(fontSize: 15)),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
