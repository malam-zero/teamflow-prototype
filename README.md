# 🚀 TeamFlow — Enterprise Project Management Dashboard

A premium, futuristic Flutter application inspired by Linear, Notion, Vercel, and Stripe Dashboard.

---

## ✨ Features

- **Login Screen** — Split-layout with animated glassmorphism card, social login buttons, animated orb background
- **Dashboard** — Stat cards, custom line/donut charts, active projects grid, activity timeline, team overview
- **Kanban Board** — Horizontal task columns (Todo / In Progress / Review / Done), task detail slide-over panel, priority badges, attachments
- **Team Screen** — Beautiful member cards with online status, role badges, activity stats
- **Settings** — Profile, Preferences (dark mode toggle), Notifications, Security (2FA), Billing

---

## 🎨 Design System

| Token | Value |
| :--- | :--- |
| Background | `#0F1117` |
| Surface | `#161B27` |
| Card | `#1C2333` |
| Primary | `#6366F1` (Indigo) |
| Accent | `#06B6D4` (Cyan) |
| Purple | `#8B5CF6` |
| Success | `#10B981` |
| Warning | `#F59E0B` |
| Error | `#EF4444` |
| Font | Outfit (Google Fonts) |

---

## 📦 Dependencies

```yaml
google_fonts: ^6.2.1      # Outfit typeface
flutter_animate: ^4.5.0   # Elegant entrance animations
```

---

## 🛠 Setup

### Prerequisites

- Flutter SDK ≥ 3.1.0
- Dart SDK ≥ 3.1.0

### Steps

```bash
# 1. Create a new Flutter project
flutter create my_teamflow
cd my_teamflow

# 2. Replace all files with the TeamFlow source:
#    - pubspec.yaml
#    - lib/main.dart
#    - lib/app_theme.dart
#    - lib/widgets/common_widgets.dart
#    - lib/screens/login_screen.dart
#    - lib/screens/main_shell.dart
#    - lib/screens/dashboard_screen.dart
#    - lib/screens/tasks_screen.dart
#    - lib/screens/team_screen.dart
#    - lib/screens/settings_screen.dart

# 3. Install dependencies
flutter pub get

# 4. Run the app
flutter run -d chrome        # For web (recommended for desktop layout)
flutter run -d macos         # For macOS desktop
flutter run                  # For connected mobile device
```

### Web (Best Experience)

```bash
flutter run -d chrome --web-renderer canvaskit
```

---

## 📁 File Structure

```text
lib/
├── main.dart                    # App entry point
├── app_theme.dart               # Colors, typography, design tokens
├── widgets/
│   └── common_widgets.dart      # GlassCard, StatCard, Avatar, Charts, etc.
└── screens/
    ├── login_screen.dart        # Login with animated background
    ├── main_shell.dart          # Responsive sidebar + bottom nav
    ├── dashboard_screen.dart    # Analytics dashboard
    ├── tasks_screen.dart        # Kanban board + task detail
    ├── team_screen.dart         # Team members grid
    └── settings_screen.dart     # Profile & settings
```

---

## 🖥 Responsive Breakpoints

| :--- | :--- |
| > 900px | Sidebar navigation + full desktop layout |
| ≤ 900px | Bottom navigation + mobile-optimized content |

---

## 🎯 Navigation Flow

```text
LoginScreen ──(login)──► MainShell
                              │
                    ┌─────────┼─────────┐─────────┐
                    ▼         ▼         ▼         ▼
               Dashboard   Tasks      Team    Settings
```

---

Built with Flutter · Dark Mode First · Enterprise SaaS Aesthetic
