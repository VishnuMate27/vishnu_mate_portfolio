# 🚀 Vishnu Mate — Flutter Portfolio App

A production-quality, fully-responsive **Flutter portfolio application** converted from a React/Tailwind web app. Built with **MVVM architecture** on top of a **Clean Architecture layering**, featuring dark/light theming, smooth animations, and a modular codebase that's easy to extend and maintain.

---

## 📸 Sections

| Section          | Description                                                                                       |
| ---------------- | ------------------------------------------------------------------------------------------------- |
| **Hero**         | Full-screen intro with animated particle network, CTA buttons, social links, and scroll indicator |
| **About**        | Bio text with highlighted tech stack, glassmorphic card, and stat counters                        |
| **Skills**       | Categorised skill cards with hover effects and summary stats                                      |
| **Projects**     | Featured projects with image hover overlay, tech chips, highlights, and live/GitHub links         |
| **Experience**   | Timeline-style work history with metric badges and achievement highlights                         |
| **Achievements** | Award cards with animated hover lift + certifications panel                                       |
| **Contact**      | Contact info tiles, social links, and a validated contact form with submission state              |
| **Footer**       | Brand, quick nav links, contact info, and copyright                                               |

---

## 🏗️ Architecture — MVVM + Clean Architecture Layers

```
lib/
├── core/                          # Framework-independent utilities
│   ├── constants/
│   │   └── app_constants.dart     # All app-wide strings & URLs
│   ├── theme/
│   │   └── app_theme.dart         # Light & dark ThemeData
│   └── utils/
│       ├── url_utils.dart         # URL / email / phone launcher helpers
│       └── responsive_utils.dart  # Breakpoint helpers
│
├── data/                          # Data layer
│   ├── models/
│   │   └── portfolio_models.dart  # Immutable domain models (Project, Experience, …)
│   └── repositories/
│       └── portfolio_repository.dart  # Single source of truth for all content
│
└── presentation/                  # UI layer
    ├── viewmodels/
    │   └── portfolio_viewmodel.dart   # MVVM ViewModel (ChangeNotifier)
    ├── screens/
    │   └── portfolio_screen.dart      # Main scrollable single-page screen
    └── widgets/
        ├── navigation/            # AppBar + mobile drawer
        ├── hero/                  # Hero section + particle painter
        ├── about/                 # About text + tech stack card
        ├── skills/                # Skill category grid
        ├── projects/              # Project cards with image hover
        ├── experience/            # Experience timeline
        ├── achievements/          # Achievement cards + certifications
        ├── contact/               # Contact form + info panel
        ├── footer/                # Site footer
        └── common/                # Shared: SectionHeader, TechChip, StatCard, PrimaryBadge
```

### Why MVVM over BLoC for this project?

This is a **portfolio/content app** with minimal business logic. MVVM with `Provider` is the right trade-off:

- ✅ Less boilerplate than BLoC events/states for UI-state changes
- ✅ `PortfolioViewModel` is easy to unit-test (no stream subscriptions)
- ✅ Repository pattern keeps data fully decoupled from the UI
- ✅ Straightforward to swap `Provider` for `Riverpod` or `BLoC` without touching the repository or models

---

## 📦 Dependencies

| Package                | Purpose                                         |
| ---------------------- | ----------------------------------------------- |
| `provider`             | MVVM ChangeNotifier state management            |
| `flutter_animate`      | Declarative, chainable entry animations         |
| `animate_do`           | Additional pre-built animation presets          |
| `google_fonts`         | Inter typeface matching the original web design |
| `font_awesome_flutter` | GitHub, LinkedIn, Twitter icons                 |
| `cached_network_image` | Project images with placeholder/error fallback  |
| `url_launcher`         | Open GitHub, LinkedIn, email, phone links       |
| `go_router`            | (Ready for multi-route expansion)               |

---

## 🚀 Getting Started

### Prerequisites

- Flutter **≥ 3.0.0**
- Dart **≥ 3.0.0**
- A device/emulator or Chrome (for web)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/yourusername/Vishnu_portfolio.git
cd Vishnu_portfolio

# 2. Install dependencies
flutter pub get

# 3. Run on your preferred target
flutter run                   # default device
flutter run -d chrome         # web
flutter run -d macos          # macOS desktop
```

### Build for production

```bash
# Web
flutter build web --release

# Android APK
flutter build apk --release

# iOS (macOS required)
flutter build ios --release

# macOS desktop
flutter build macos --release
```

---

## 🎨 Customisation Guide

All personal data lives in **two files only** — no need to touch any widget code:

### 1. Update personal info — `lib/core/constants/app_constants.dart`

```dart
static const String name = 'Your Name';
static const String email = 'your@email.com';
static const String githubUrl = 'https://github.com/yourhandle';
// ... etc.
```

### 2. Update portfolio content — `lib/data/repositories/portfolio_repository.dart`

Add/remove projects, experiences, achievements, or certifications by editing the lists returned by the repository methods. Each method returns a typed list of models defined in `portfolio_models.dart`.

### 3. Swap the color palette — `lib/core/theme/app_theme.dart`

```dart
static const Color primary = Color(0xFF6366F1); // Change to any color
```

---

## 🌗 Dark / Light Mode

Theme toggle is built in. The `PortfolioViewModel.toggleTheme()` method flips `ThemeMode` and `MaterialApp` rebuilds instantly. The preference is held in memory; persist it with `shared_preferences` if needed:

```dart
// In PortfolioViewModel.toggleTheme():
_isDarkMode = !_isDarkMode;
await prefs.setBool('isDarkMode', _isDarkMode); // add this line
notifyListeners();
```

---

## 📱 Responsive Breakpoints

| Breakpoint      | Target        |
| --------------- | ------------- |
| `< 600 px`      | Mobile phones |
| `600 – 1024 px` | Tablets       |
| `≥ 1024 px`     | Desktop / Web |

Each section detects the current breakpoint via `MediaQuery` and switches between a single-column (mobile) and multi-column (desktop) layout. The navigation collapses to a drawer on screens narrower than 900 px.

---

## 🧪 Testing

```bash
# Unit tests (ViewModel + Repository)
flutter test test/unit/

# Widget tests
flutter test test/widget/

# All tests
flutter test
```

Example unit test for the ViewModel:

```dart
test('toggleTheme switches from dark to light', () {
  final vm = PortfolioViewModel(PortfolioRepository.instance);
  expect(vm.isDarkMode, true);
  vm.toggleTheme();
  expect(vm.isDarkMode, false);
});
```

---

## 📂 Adding a New Section

1. Create `lib/data/models/` entry if a new model is needed.
2. Add data method to `PortfolioRepository`.
3. Expose it from `PortfolioViewModel` (one line).
4. Create `lib/presentation/widgets/<section>/` widget folder.
5. Add a `GlobalKey` and `KeyedSubtree` in `portfolio_screen.dart`.
6. Add the section name to `AppConstants.navSections`.

---

## 🌐 Deploying to Web

```bash
flutter build web --release --base-href /
# Output is in build/web/ — deploy to Vercel, Netlify, Firebase Hosting, or GitHub Pages
```

For GitHub Pages specifically:

```bash
flutter build web --release --base-href /Vishnu_portfolio/
```

---

## 📄 Connecting the Contact Form to a Real Backend

The form currently simulates a submission. Replace the `TODO` in `PortfolioViewModel.submitContactForm()`:

```dart
// Option 1: EmailJS (no backend)
// Option 2: Firebase Functions
// Option 3: Any REST API
await http.post(
  Uri.parse('https://your-api.com/contact'),
  body: jsonEncode(_formData.toJson()),
  headers: {'Content-Type': 'application/json'},
);
```

---

## 🤝 Contributing

Pull requests are welcome. For major changes, open an issue first to discuss what you'd like to change.

---

## 📜 License

MIT © Vishnu Mate
"# vishnu_mate_portfolio" 
