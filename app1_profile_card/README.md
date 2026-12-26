# App 1 — Student Digital ID & Profile Card

**Student:** Ochidi Nafiu Muhammed · **Matric No.:** 24/10MSS055 · **GitHub:** [@MODEV02428](https://github.com/MODEV02428)

A rounded Plum & Apricot take on a student digital ID: warm porcelain paper, a white card with a gradient plum banner, a circular initials avatar, a bio card, rounded contact tiles and a working light/dark switch.

## Design

- **Palette ("Plum & Apricot"):** Porcelain `#FBF6F2`, Surface `#FFFFFF`, Ink `#2B1B2F`, Plum `#5B2A68`, Plum Deep `#3D1B4B`, Apricot `#EE8B60`, Plum Soft `#F4E8EE`, Apricot Soft `#FFE6D9`, Sage `#7DB59A`, Line `#EADCE2`, error red `#C43D4B`.
- **Dark mode:** Background `#1A101C`, surface `#241827`, raised surface `#2E1F32`, ink text `#F9EFF4`, lighter plum `#D7A6E5`, lighter apricot `#FFB38D`, rules `#3F2C44`, error `#FF8E98`.
- **Type:** bundled Archivo (weights 400–900), tight tracking on the centred name, tabular figures on the matric number.
- **Shape:** soft 18–28 px radii, white cards with hairline borders, gradient plum brand panels, pill badges and gentle plum-tinted shadows.

## Features

- Rounded ID card with a gradient plum banner, `TAU` pill and an overlapping `CircleAvatar` inside a white ring showing the initials `ONM`. The full name sits centred at 32 px on phones (48 px wide, 28 px narrow), followed by an apricot-soft `300 Level` pill, the department and a plum-soft matric panel (`24/10MSS055`).
- "Profile" section with the bio inside a white rounded card next to an apricot-soft quote icon.
- Rounded "Contact" tiles built with `ListTile` rows for email, phone and GitHub. Each row has a tinted icon tile, label above value, and a copy button; tapping copies the value and shows a rounded floating SnackBar.
- Light/dark mode toggle in the rounded masthead, driven by `ThemeData` + `ThemeMode` (not hard-coded colour swaps).
- Responsive: stacked on phones; profile and contact sections sit side by side when the content area is 720 px or wider. The ID card widens at 680 px and scales its avatar and headline. Capped at 960 px and scrollable; no overflow at 320 px.

## Screenshots

Captured on a Pixel 7 emulator (Android 16 / API 36, 1080 × 2400).

| Light mode | Dark mode | Contact section (dark, scrolled) |
| --- | --- | --- |
| ![Profile in light mode](screenshots/profile_light.png) | ![Profile in dark mode](screenshots/profile_dark.png) | ![Contact section](screenshots/profile_contacts.png) |

## Run it

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

There are 4 widget tests in `test/widget_test.dart` covering the identity sheet, profile/contact details, the theme toggle and a 320 px narrow-screen layout check.

## Personalise it

All profile text lives in one place: `lib/data/student_profile.dart`. Edit that object to change the name, matric number, department, level, bio, email, phone and GitHub handle. The avatar initials are generated from the first letter of up to three words in the full name.

## Folder structure

```text
assets/fonts/                  # Archivo 400–900 + OFL licence
lib/
├── main.dart                  # App entry point + ThemeMode state
├── data/
│   └── student_profile.dart   # The profile details (edit this)
├── models/
│   └── student.dart           # StudentProfile model + initials getter
├── screens/
│   └── profile_screen.dart    # Masthead, toggle, responsive page, copy SnackBar
├── theme/
│   └── app_theme.dart         # Plum & Apricot tokens + light/dark ThemeData
└── widgets/
    ├── id_card.dart           # Rounded ID card with banner + overlapping avatar
    └── contact_row.dart       # Rounded ListTile contact tile
```

## How the theme toggle works

`ProfileCardApp` is a `StatefulWidget` that holds a single `bool _isDarkMode`. The `Switch` in the masthead calls `onToggleTheme`, which calls `setState` in the root widget. `MaterialApp.themeMode` switches between `ThemeMode.light` and `ThemeMode.dark`, and every widget reads its text, card and pill colours from `Theme.of(context).colorScheme` — so the whole screen updates at once. The brand plum and apricot stay fixed in both themes so the gradient banner and accent pills keep their contrast.
