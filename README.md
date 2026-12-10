# MyPortfolio — Flutter mobile app

A cross-platform **Flutter** app that presents the portfolios of two computer science students in a single application.
One reusable portfolio **template** displays each student's profile, skills, projects, education and experience — with full **CRUD**, **local persistence** and a live **GitHub REST API** integration.

![Flutter](https://img.shields.io/badge/Flutter-3-02569B?logo=flutter) ![Dart](https://img.shields.io/badge/Dart-3.10-0175C2?logo=dart) ![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-555)

## Features

- **One template, two portfolios** — `PortfolioPage(student: ...)` contains no hard-coded data: the same page renders any student passed to it.
- **Profile / Skills / Projects tabs** with a personal accent colour per student (theme applied to the whole page).
- **Full CRUD** on skills, projects, education and experience, through bottom-sheet forms with validation (`Form`, `GlobalKey<FormState>`, `TextFormField` validators) and delete confirmation dialogs.
- **Profile editing** on a dedicated page (name, title, bio, contacts, GitHub login, accent colour picker).
- **Persistence** — data is serialized to JSON and saved with `shared_preferences`; the first launch loads the seed file `assets/data/portfolios.json`. A reset action restores the original data.
- **REST API** — the GitHub page calls `https://api.github.com/users/<login>/repos` with `http`, and handles loading, errors (offline, 403/404) and a *Retry* button via `FutureBuilder`.
- **External links** — open a repository or a LinkedIn profile in the browser (`url_launcher`).
- **Unit tests** on the models (JSON → objects → JSON round trip).

## Architecture

The code follows a simple **Model / Service / UI** split:

```
lib/
├── main.dart                 # MaterialApp, dark theme
├── models/                   # Student, Education, Experience, Skill, Project, GithubRepo (fromJson / toJson)
├── services/
│   ├── storage_service.dart  # load / save / reset with SharedPreferencesAsync
│   └── github_service.dart   # GitHub REST API call (http + jsonDecode)
├── pages/
│   ├── home_page.dart        # owns the list of students, loads and saves it
│   ├── portfolio_page.dart   # THE template: header + 3 tabs
│   ├── edit_profile_page.dart
│   └── github_page.dart      # FutureBuilder over the GitHub API
├── widgets/                  # small reusable widgets (one per file): cards, forms, tabs, chips…
└── theme/                    # AppColors palette and AppTheme
```

**Data flow:** `HomePage` owns the `List<Student>`. It opens `PortfolioPage` with `Navigator.push` and passes an `onChanged` callback. After every change, the portfolio page calls `setState`, then `onChanged()` so that the home page saves the data, then shows a `SnackBar`.

**State management:** plain `StatefulWidget` + `setState` and callbacks — no external state library, on purpose, to keep the code short and easy to explain.

## Tech stack

Flutter · Dart 3 · Material 3 · `http` · `shared_preferences` · `url_launcher` · custom fonts (Fraunces, Manrope, JetBrains Mono — SIL Open Font License)

## Getting started

```bash
git clone https://github.com/louatiyessine/my-portfolio-flutter.git
cd my-portfolio-flutter
flutter pub get
flutter run            # pick an emulator, a phone, Chrome or Windows
```

Run the tests and the analyzer:

```bash
flutter test
flutter analyze
```

> The contact details of the second student in `assets/data/portfolios.json` are placeholders.

## Context

Academic project — *Mobile Development* module, 3rd year Computer Science (GLSI), IIT Sfax, 2026.

**Authors:** Mouhamed Yessine Louati ([GitHub](https://github.com/louatiyessine) · [LinkedIn](https://www.linkedin.com/in/yessine-louati-047254330/)) and Mohamed Chaabouni ([GitHub](https://github.com/mohamedchaabouni23-15)).
