<div align="center">

# ⚡ Excelerate Mobile Application

**Flutter mobile app for the Excelerate experiential learning platform — SLU 0607 MAD Team 4**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Status](https://img.shields.io/badge/Status-In%20Development-orange)]()
[![Team](https://img.shields.io/badge/Team-SLU%200607%20MAD%20Team%204-blue)]()

Internships · Masterclasses · Global Competitions · Workshops · Seminars
**Now built for the phone, not a desktop browser tab.**

[🌐 Visit Excelerate](https://4excelerate.org)

</div>

---

## 🌍 Vision

Most Excelerate learners reach the internet primarily through a smartphone, not a
laptop. This app closes that gap — bringing the full Excelerate experience
(discovering opportunities, applying, completing team-based program work, and staying
on top of deadlines) natively onto iOS and Android, with two things a web tab can't
give you: push notifications and offline access.

---

## 🎯 Objectives

- 📱 Give learners a mobile-first way to discover, apply to, and complete Excelerate
  opportunities (internships, workshops, competitions, courses) from anywhere.
- 🚀 Replace the slow, unoptimized mobile-browser experience with a native,
  purpose-built interface.
- 🔔 Close the communication gap with real push notifications for deadlines,
  application updates, and announcements.
- 📥 Support offline access to cached schedules, saved resources, and downloaded
  materials.
- 🛠️ Give admins a lightweight mobile console to publish opportunities, review
  applications, monitor intern progress, and broadcast announcements without needing a
  desktop.
- 📈 Increase learner engagement and retention by making regular check-ins effortless.

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter (iOS + Android from a single codebase) |
| Language | Dart |
| State Management | `setState` (built-in) — no external package yet |
| Backend | Firebase |
| Auth | Firebase Authentication |

> State management currently relies on Flutter's built-in `setState`. As the app
> grows past the current screen count, consider migrating to Provider or Riverpod to
> keep state predictable across the program workspace, chat, and notifications flows.

---

## ✅ Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.x
- Dart 3.x (bundled with Flutter)
- Android Studio (for Android builds/emulator) or Xcode (for iOS builds/simulator, macOS only)
- A Firebase project with Android/iOS apps registered (see Environment Setup below)

---

## 📁 Project Structure

```text
excelerate_app/
├── lib/
│   ├── main.dart              # App entry point
│   ├── app.dart               # MaterialApp, theme, root config
│   ├── routes.dart            # Named route table for every screen
│   ├── screens/               # One file per screen (see Navigation flow below)
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   ├── forgot_password_screen.dart
│   │   ├── home_screen.dart
│   │   ├── opportunity_listing_screen.dart
│   │   ├── opportunity_details_screen.dart
│   │   ├── application_screen.dart
│   │   ├── my_applications_screen.dart
│   │   ├── program_workspace_screen.dart
│   │   ├── team_chat_screen.dart
│   │   ├── calendar_screen.dart
│   │   ├── badges_screen.dart
│   │   ├── feedback_screen.dart
│   │   ├── notifications_screen.dart
│   │   └── profile_screen.dart
│   ├── widgets/               # Shared widgets (e.g. bottom nav bar)
│   │   └── bottom_nav_bar.dart
│   ├── models/                # Data models: AppUser, Opportunity, Application
│   │   ├── user.dart
│   │   ├── opportunity.dart
│   │   └── application.dart
│   ├── services/              # API calls, Firebase, authentication logic
│   └── utils/                 # Helper functions, constants, formatters
├── test/
│   └── widget_test.dart       # Smoke test
├── android/
├── ios/
├── web/
├── assets/
│   └── images/
├── pubspec.yaml
└── analysis_options.yaml
```

> **Note on platform folders:** `android/`, `ios/`, and `web/` are committed as
> lightweight placeholders so the repository stays focused on Dart source. Run
> `flutter create .` from the project root (with the Flutter SDK installed) to
> generate the full native platform projects around the existing `lib/` code.

---

## 🗺️ Navigation Flow

The app is organized around a persistent bottom navigation bar with four tabs —
**Home, Explore, Schedule, Profile** — plus a linear auth flow before it, and a few
screens reached by drilling into content rather than the tab bar.

```text
Splash
  ├─→ Login ──→ Forgot Password
  └─→ Sign Up
        ↓
   [ Home ]─────────────────────────────────────────────────┐
     │  (bottom nav: Home · Explore · Schedule · Profile)   │
     │                                                       │
     ├─ Home ── Notifications                                │
     │                                                       │
     ├─ Explore (Opportunity Listing)                        │
     │     └─→ Opportunity Details ("Know more")             │
     │            └─→ Apply / Application                    │
     │                   └─→ My Applications                 │
     │                          └─→ Program Workspace         │
     │                                 ├─→ Team & Chat        │
     │                                 └─→ Feedback / Survey  │
     │                                                       │
     ├─ Schedule (Calendar)                                  │
     │                                                       │
     └─ Profile                                              │
           ├─→ Badges & Certificates                         │
           └─→ Settings / Account                            │
```

**Screen list** (see `lib/routes.dart` for the corresponding named routes):

| # | Screen | Purpose |
|---|--------|---------|
| 1 | Splash / Onboarding | Logo, tagline, entry into Sign up or Log in |
| 2 | Login | Email/password sign-in, link to Forgot Password and Sign Up |
| 3 | Forgot Password | Email-based password reset |
| 4 | Sign Up | Account creation |
| 5 | Home Dashboard | Upcoming items and recent announcements |
| 6 | Opportunity Listing | Search and filter internships, workshops, competitions, courses |
| 7 | Opportunity Details | Full description, tags, Apply now |
| 8 | Apply / Application | Resume upload, motivation statement, submit |
| 9 | My Applications | Status tracker (applied / in review / accepted / completed) |
| 10 | Program Workspace | Weekly tasks and deliverable uploads |
| 11 | Team & Chat | Teammates list and in-app messaging |
| 12 | Calendar / Schedule | Meeting times and deadlines |
| 13 | Badges & Certificates | Earned badges, share action, certificates |
| 14 | Feedback / Survey | Rating and comments after a program or session |
| 15 | Notifications | Announcements and alerts feed |
| 16 | Profile | Account menu, settings entry point |

---

## 📌 Screen Progress

> Track implementation status here as screens move from wireframe to working UI to
> Firebase-connected.

- [ ] Splash / Onboarding
- [ ] Login
- [ ] Forgot Password
- [ ] Sign Up
- [ ] Home Dashboard
- [ ] Opportunity Listing
- [ ] Opportunity Details
- [ ] Apply / Application
- [ ] My Applications
- [ ] Program Workspace
- [ ] Team & Chat
- [ ] Calendar / Schedule
- [ ] Badges & Certificates
- [ ] Feedback / Survey
- [ ] Notifications
- [ ] Profile

---

## 📸 Screenshots

> Screenshots below show the current low-fidelity wireframe designs. These will be
> replaced with real app screenshots as screens are implemented.

### 🎓 Learner Screens

<div align="center">

| Main | Sign Up | Login |
|------|---------|-------|
| <img src="assets/screenshots/main.png" width="200"/> | <img src="assets/screenshots/sign_up.png" width="200"/> | <img src="assets/screenshots/login.png" width="200"/> |

| Home | Program | Program Details |
|------|---------|-----------------|
| <img src="assets/screenshots/learner_dashboard.png" width="200"/> | <img src="assets/screenshots/programs.png" width="200"/> | <img src="assets/screenshots/program_details.png" width="200"/> |

| Learner Feedback | Learner Profile |
|------------------|-----------------|
| <img src="assets/screenshots/learner_feedback.png" width="200"/> | <img src="assets/screenshots/learner_profile.png" width="200"/> |

</div>

### ⚙️ Admin Screens

<div align="center">

| Login | Admin Dashboard | Program Management |
|-------|-----------------|--------------------|
| <img src="assets/screenshots/admin_login.png" width="200"/> | <img src="assets/screenshots/admin_dashboard.png" width="200"/> | <img src="assets/screenshots/admin_programs.png" width="200"/> |

| Intern Roster | Admin Profile | Admin Learner Feedback |
|---------------|---------------|------------------------|
| <img src="assets/screenshots/admin_learners.png" width="200"/> | <img src="assets/screenshots/admin_profile.png" width="200"/> | <img src="assets/screenshots/admin_learner_feedback.jpeg" width="200"/> |

</div>

---

## 🎬 Demo

> A short walkthrough of the Excelerate Mobile App in action.

Video tags don't render on GitHub — click below to watch instead:

[▶️ Watch the demo](assets/demo/demo.mov)

---

## 🚀 Getting Started

```bash
# 1. Install the Flutter SDK: https://docs.flutter.dev/get-started/install
# 2. Clone this repo
git clone https://github.com/alhajifuad/excelerate-app.git
cd excelerate-app

# 3. Generate native platform projects
flutter create .

# 4. Install dependencies
flutter pub get

# 5. Complete Firebase setup (see below) before running

# 6. Run the app
flutter run
```

---

## 🔥 Environment Setup (Firebase)

This app uses Firebase for authentication and backend services. Platform config
files are **not committed** to the repo and must be added locally:

1. Create/access the shared Firebase project (ask a team lead for access if you don't have it).
2. Register an Android app and download `google-services.json` → place it in `android/app/`.
3. Register an iOS app and download `GoogleService-Info.plist` → place it in `ios/Runner/`.
4. If using FlutterFire CLI instead:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This generates `lib/firebase_options.dart` automatically.
5. Never commit `google-services.json`, `GoogleService-Info.plist`, or
   `firebase_options.dart` if the Firebase project contains real user data — confirm
   with the team whether these are meant to be gitignored or shared internally.

---

## 🧪 Testing

```bash
flutter test
```

Widget tests live in `test/`. When adding a new screen, include at minimum a smoke
test confirming the screen builds without error; add interaction tests for anything
with form validation or navigation logic.

---

## 👤 Author

**Fuad Haruna** — Mobile App Engineering Intern, Excelerate
alhajifuad074@gmail.com · [GitHub](https://github.com/alhajifuad)

---

## 👥 Collaborators / Team Members

| Name | Role | GitHub |
|------|------|--------|
| Fuad Haruna | Mobile App Engineering Intern | [@AlhajiFuad](https://github.com/alhajifuad) |
| Michaela Browers | Mobile App Engineering Intern | [@TwoOceans64](https://github.com/TwoOceans64) |
| Samantha Emmanuel | Mobile App Engineering Intern | [@Samantha292](https://github.com/samantha292) |
| Daniyal Sohail | Mobile App Engineering Intern | [@Danso-123](https://github.com/danso-123) |
| Nanda Angelika | Mobile App Engineering Intern | [@NandaAngelika](https://github.com/NandaAngelika) |
| Silah Tarbai | Mobile App Engineering Intern | — |

---

## 🤝 Contributing

This project is developed collaboratively as part of the Excelerate Mobile App
Engineering internship.

### Branching strategy

- `main` — stable, production-ready code only
- `dev` — active development branch; all features merge here first
- `feature/screen-name` — one branch per screen or feature (e.g. `feature/login-screen`, `feature/home-dashboard`)

> ⚠️ **As of now, `dev` doesn't exist on the remote yet.** Until it's created, branch
> from `main` instead:
> ```bash
> git checkout main
> git pull origin main
> git checkout -b feature/your-screen-name
> ```
> Once `dev` is created, delete this note and use the workflow below as written.

### Workflow

1. Clone the repository
   ```bash
   git clone https://github.com/alhajifuad/excelerate-app.git
   ```
2. Create your feature branch from `dev`
   ```bash
   git checkout dev
   git pull origin dev
   git checkout -b feature/your-screen-name
   ```
3. Make your changes and commit with a clear message
   ```bash
   git add .
   git commit -m "feat: implement login screen UI"
   ```
4. Push your branch
   ```bash
   git push origin feature/your-screen-name
   ```
5. Open a Pull Request into `dev` — do not push directly to `main`

### Commit message format

Use this format to keep the commit history clean and readable:

| Prefix | Use for |
|--------|---------|
| `feat:` | New screen or feature |
| `fix:` | Bug fix |
| `style:` | UI or formatting changes |
| `refactor:` | Code restructure without changing behavior |
| `docs:` | README or documentation updates |
| `test:` | Adding or updating tests |
| `chore:` | Tooling, dependencies, config changes |

**Example:** `feat: add opportunity listing screen with search and filter`

---

## 📄 License

This is a private/internal project developed for the Excelerate Mobile App
Engineering internship program. No public license is granted; all rights reserved by
the team and Excelerate unless otherwise agreed.

---

## 📌 Status

> 🟡 **In Development** — Initial project scaffold complete: folder structure,
> routing, data models, and placeholder screens for every screen in the product
> wireframes. Firebase is integrated for auth/backend. Screens will be implemented one
> at a time against the approved low-fidelity designs — see Screen Progress above for
> current status.