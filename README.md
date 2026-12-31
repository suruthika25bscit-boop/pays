# PaySafe — UPI Safety Awareness Mobile Application

| Field | Value |
| --- | --- |
| **Application Name** | PaySafe |
| **Application ID** | `com.paysafe.app` |
| **Platform** | Android (Flutter) |
| **Version** | `1.0.0+1` |
| **Repository** | https://github.com/suruthika25bscit-boop/pays.git |

---

## Project Description

**PaySafe** is a modern, simple, and elegant Android mobile application built with **Flutter** and **Dart** (Material 3) focused on **UPI digital payment safety and fraud awareness**. It helps users understand how UPI works, recognize scams (phishing, fake QR codes, suspicious links, collect traps), verify payment security before transactions, learn their RBI/NPCI consumer rights, and report fraud rapidly using official channels.

---

## Features

- **Secure Registration & Login**
  - Sign In / Register switcher with strict form validation (name, email, 10-digit mobile, UPI ID, strong password rules).
  - Live password strength meter, terms acceptance, forgot-password flow, and biometric quick demo sign-in.
  - Pure-Dart salted iterated **SHA-256** password hashing, constant-time comparison, and 5-attempt/30s lockout protection.
  - Demo account: `suruthika@paysafe.app` / `PaySafe@123`.
- **PaySafe Home Dashboard**
  - Dynamic Safety Score & Wallet Balance card (with hide/show toggle).
  - Quick actions (`QR Check`, `Verify ID`, `Alerts`, `1930 SOS`), Golden Rule banner, 8-card **UPI Safety Center**, and recent activity preview.
- **UPI Introduction & Awareness Hub**
  - *What is UPI?*, 4-step working process, and core concepts (`VPA`, `UPI PIN`, `NPCI`, `QR Code`, `Collect Request`, `UTR`).
  - Category-filterable learning modules with completion tracking and swipeable daily safety tips.
- **UPI Safety Guide & Step-by-Step Tutorial**
  - 3-tab guide covering **PIN Protection**, **OTP Security**, and **Safe Payment Practices**.
  - Interactive 6-step `Stepper` tutorial for making secure UPI transactions end-to-end.
- **Fraud Awareness & Reporting**
  - Detailed coverage of **Phishing**, **Fake QR Codes**, **Payment & Refund Scams**, and **Suspicious Links**.
  - Golden Hour SOS screen with official channels (`1930`, `cybercrime.gov.in`, `cms.rbi.org.in`, `14448`, Chakshu), one-tap copy, emergency steps, and evidence checklist.
- **User Rights, Responsibilities & Pre-Payment Checklist**
  - Consumer protection rights, complaint escalation ladder, and RBI/NPCI regulations.
  - User responsibilities with interactive **Safe UPI Pledge**.
  - 8-item pre-payment safety verification checklist with live risk/readiness meter (`0–100%`).
- **Interactive Quiz, FAQs, Bookmarks & Global Search**
  - 8-question UPI safety quiz with instant feedback, explanations, score badge, best-score tracking, and answer review.
  - Searchable, filterable **Security FAQs** (10 common doubts).
  - **Bookmark** important safety articles and manage them in **Saved Articles**.
  - **Global Search** indexing topics, fraud guides, guidelines, and FAQs with popular query chips.
- **Interactive Safety Tools (Client-Side Risk Analyzers)**
  - **QR Safety Checker**: parses `upi://pay?...` QR strings, displays payee/amount/note, and flags scam keywords or missing fields.
  - **Verify UPI ID**: validates VPA format, checks recognized PSP/bank handles, and warns on spoofed terms.
  - **Phishing Link Checker**: inspects suspicious URLs for HTTP, raw IP hosts, shorteners (`bit.ly`), risky TLDs, `.apk` downloads, and phishing words without opening them.
- **Alerts & Safety Reminders**
  - Reminder preference toggles (*Daily Tip*, *QR Caution*, *Weekly Checkup*), instant reminder trigger, and unread notification center.
- **Profile, Navigation & Responsive Theming**
  - Modern 5-tab bottom navigation bar (**Home**, **Learn**, **Quiz**, **Safety**, **Profile**).
  - Personal details, quiz accuracy, saved count, and learning progress bar on Profile.
  - **Light / Auto / Dark** theme selector and responsive breakpoints/max-width layouts for compact phones through tablets.

---

## Technologies Used

- **Framework:** Flutter (Material 3)
- **Language:** Dart (`>=3.3.0 <4.0.0`)
- **Platform Scaffold:** Android (Gradle 8.3, Kotlin 1.9, Flutter v2 embedding)
- **State Management:** `ChangeNotifier` + `InheritedNotifier` (`AppStateScope`)
- **Security:** Pure-Dart salted iterated SHA-256 hashing (`dart:convert`, `dart:math`)
- **Linting & Testing:** `flutter_lints`, `flutter_test`

---

## Project Structure

```text
lib/
├── main.dart                     # App entry, theme mode & auth gate
├── data/
│   └── mock_data.dart            # Initial sample contacts, cards, transactions & alerts
├── models/
│   └── models.dart               # Core domain models & enums
├── screens/                      # 21 feature & utility screens
├── services/
│   └── auth_service.dart         # Salted SHA-256 auth, lockout & password reset
├── state/
│   └── app_state.dart            # Centralized ChangeNotifier store
├── theme/
│   └── app_theme.dart            # Material 3 light & dark palettes
├── utils/
│   ├── app_constants.dart        # App metadata & official helpline constants
│   ├── formatters.dart           # Currency & relative date formatters
│   └── validators.dart           # Name, email, phone, UPI ID & password validators
└── widgets/                      # Reusable cards, quick actions, tiles & responsive layout
```

---

## Installation & Running

### Prerequisites
- Flutter SDK (`>=3.3.0`)
- Android Studio / Android SDK & Emulator (or physical Android device with USB debugging)

### Steps
```bash
# 1. Clone the repository
git clone https://github.com/suruthika25bscit-boop/pays.git
cd pays

# 2. Install dependencies
flutter pub get

# 3. Verify static analysis & tests
flutter analyze
flutter test

# 4. Run on a connected Android device or emulator
flutter run

# 5. Run on Web browser via localhost
flutter run -d chrome --web-hostname localhost --web-port 8080

# 6. Build a release APK or Web bundle
flutter build apk --release
flutter build web --release
```

> **Automated APK Builds:** Every push to `master` triggers the [GitHub Actions CI workflow](.github/workflows/flutter_ci.yml), which runs `flutter analyze`, `flutter test`, builds `app-release.apk`, and uploads it as the downloadable `paysafe-release-apk` artifact.

---

## Documentation & Governance

- [ENDUSER.md](ENDUSER.md) — Step-by-step end-user usage guide
- [CHANGELOG.md](CHANGELOG.md) — Version history
- [CONTRIBUTING.md](CONTRIBUTING.md) — Contribution & testing guidelines
- [LICENSE](LICENSE) — MIT License

---

## Technical Workflow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["AppStateScope + ThemeMode"]
    B --> C{"Authenticated?"}
    C -- No --> D["AuthScreen (Sign In / Register)"]
    D --> E["Validators + AuthService (Salted SHA-256)"]
    E -- Success --> F["MainShell (5-Tab Bottom Navigation)"]
    C -- Yes --> F
    F --> G["Home (Safety Center, Search, Alerts)"]
    F --> H["Learn (Awareness Hub, Intro, Bookmarks)"]
    F --> I["Quiz (8 Questions, Best Score)"]
    F --> J["Safety (Fraud Module, Reporting 1930)"]
    F --> K["Profile (Details, Progress, Theme, Rights, FAQs)"]
```

1. **Initialization:** `main.dart` creates a single `AppState` instance inside `AppStateScope`, binding `ThemeMode` (`light`, `system`, `dark`) and auth routing to `MaterialApp`.
2. **Authentication:** `AuthScreen` validates inputs via `Validators`, delegates registration/login to `AuthService` (salted iterated SHA-256 + constant-time compare + 5-attempt lockout), and updates `AppState.currentUser`.
3. **Navigation Shell:** `MainShell` hosts 5 root tabs in an `IndexedStack` to preserve screen state, while detail pages (Intro, Tutorial, Safety Guide, Fraud Reporting, Checklist, Bookmarks, Search, Rights, Responsibilities, FAQs, Reminders) push via `Navigator`.
4. **State Updates:** Actions like completing a learning module, bookmarking an article, saving a best quiz score, triggering a safety reminder, or switching themes call `notifyListeners()` to refresh Home, Learn, Profile, and Settings reactively.
