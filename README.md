# TAU-CSC 307 Holiday Practical — Flutter Apps

**Name:** Ochidi Nafiu Muhammed  
**Matric No.:** 24/10MSS055  
**Department:** Software Engineering  
**GitHub:** [@MODEV02428](https://github.com/MODEV02428)  
**Repository:** `tau-csc307-holiday-2410mss055`  
**Flutter version:** 3.50.4 (stable) • Dart 3.14.4  
**Platform used for screenshots:** Android 16 (API 36), Pixel 7 emulator (1080 × 2400)

This is the Software Engineering two-app submission for the TAU-CSC 307 holiday practical. It contains:

| # | App | Folder | Summary |
| --- | --- | --- | --- |
| 1 | **Student Digital ID & Profile Card** | [`app1_profile_card/`](app1_profile_card) | Responsive profile screen with a rounded plum ID card, circular avatar, bio card, contact tiles and a working light/dark mode toggle. |
| 2 | **Smart Unit & CGPA Calculator** | [`app2_unit_converter/`](app2_unit_converter) | Two-tab utility app: a 3-category unit converter and a CGPA calculator with validation. |

Both apps share a **Plum & Apricot** visual identity — soft rounded cards on warm porcelain paper, deep plum brand panels, apricot accents and Archivo typography. Each app is a standalone Flutter project with its own `pubspec.yaml`, default `.gitignore`, `lib/`, `test/`, `assets/fonts/` and `screenshots/` folders. Build output (`.dart_tool/`, `build/`) is not committed.

---

## Shared design system — "Plum & Apricot"

| Token | Hex | Role |
| --- | --- | --- |
| Porcelain | `#FBF6F2` | Page background (warm paper) |
| Surface | `#FFFFFF` | Cards, fields and tiles |
| Ink | `#2B1B2F` | Primary text |
| Plum | `#5B2A68` | Brand gradient, selected tabs, primary buttons, result and CGPA panels |
| Plum Deep | `#3D1B4B` | Gradient partner, dark accent text |
| Apricot | `#EE8B60` | One warm accent: level pill, swap button, active markers |
| Plum Soft | `#F4E8EE` | Tinted chips, matric panel, icon buttons |
| Apricot Soft | `#FFE6D9` | Soft accent badges and icon tiles |
| Sage | `#7DB59A` | Secondary status accent (B grade block) |
| Line | `#EADCE2` | Hairline borders and dividers |
| Error red | `#C43D4B` | Validation errors only, so errors don't read as the apricot accent |

Dark mode in App 1 uses background `#1A101C`, surface `#241827`, raised surface `#2E1F32`, ink text `#F9EFF4`, lighter plum `#D7A6E5`, lighter apricot `#FFB38D`, rules `#3F2C44` and error `#FF8E98`.

**Typography:** [Archivo](https://fonts.google.com/specimen/Archivo) (SIL Open Font License) is bundled in each app at weights 400–900 — no network font fetch at runtime. Headlines are set tight (negative tracking, 1.0–1.05 line height), body copy stays calm, and numbers (matric no., results, CGPA, units) use tabular figures.

**Layout rules:** soft 16–28 px corner radii, white cards on warm porcelain, gradient plum brand panels, pill buttons and chips, and gentle plum-tinted shadows. Colour is used for structure and hierarchy, not decoration. Motion appears only as feedback to an action (`AnimatedSwitcher` on the converter result, the tab indicator, ripples).

---

## App 1 — Student Digital ID & Profile Card

A single-screen rounded profile built around a gradient plum ID card with an overlapping circular initials avatar, a bio card and rounded contact tiles. The header carries a working light/dark pill switch.

### Requirements covered

- Profile avatar (`CircleAvatar` in a circular ring with generated initials `ONM`), full name, matric number, department, level and a short bio.
- Contact section built with `ListTile` rows for **email**, **phone** and **GitHub** — tinted icon tile on the left, label above the value, copy button on the right. Tapping a row copies the value and confirms with a rounded SnackBar.
- Light/dark mode toggle in the masthead, driven by `ThemeData`, `ThemeMode` and `Theme.of(context).colorScheme` (not hard-coded colour swaps).
- Responsive layout: stacked on a phone; bio and contact sit side by side when the content area is 720 px or wider. The ID card scales its circular avatar and name (48 px headline on wide screens, 32 px on phones, 28 px on very narrow phones). Content is capped at 960 px and scrolls with `SingleChildScrollView`. Tested at 320 px width with no overflow.
- Key widgets: `Scaffold`, `Column`/`Row`, `Container`, `CircleAvatar`, `SingleChildScrollView`, `ThemeData`, `ListTile`, `LayoutBuilder`, `Switch`.

### Screenshots

| Light mode | Dark mode | Contact section (dark, scrolled) |
| --- | --- | --- |
| ![Profile in light mode](app1_profile_card/screenshots/profile_light.png) | ![Profile in dark mode](app1_profile_card/screenshots/profile_dark.png) | ![Contact section](app1_profile_card/screenshots/profile_contacts.png) |

### Run and test

```bash
cd app1_profile_card
flutter pub get
flutter run
flutter test
```

`flutter test` runs **4 widget tests** covering the identity sheet, profile/contact details, the theme switch and a narrow 320 px layout check.

### Where to edit personal details

Update the single `myProfile` object in [`app1_profile_card/lib/data/student_profile.dart`](app1_profile_card/lib/data/student_profile.dart). Full app notes are in [`app1_profile_card/README.md`](app1_profile_card/README.md).

---

## App 2 — Smart Unit & CGPA Calculator

A two-tab rounded toolkit: porcelain paper, floating pill tabs, gradient plum converter results and CGPA summary cards, and soft white form cards. Both tabs keep their state when you switch between them.

### Requirements covered

**Tab 1 — Unit Converter**

- **3 categories** with a rounded `SegmentedButton`: Temperature (°C ↔ °F, plus Kelvin), Length (m, ft, cm, km, in) and Weight (kg, lb, g, oz).
- Live conversion as you type **and** a button-triggered conversion with `Form` validation.
- Circular apricot swap-units button, copy-result button and readable number formatting (up to 6 decimals, trailing zeros removed, scientific notation for very large/tiny values).
- Validation prevents empty fields, non-numeric crashes, negative length/weight, and temperatures below absolute zero.

**Tab 2 — Quick CGPA Calculator**

- Add courses with an optional title, credit units and a grade from A–F.
- CGPA, total units and total quality points recalculate dynamically on every add/remove.
- Remove any course with its circular remove button.
- Input validation prevents empty fields, decimals, non-numeric input, negative/zero units and values above 12 units.

```text
quality points = grade point × credit units
CGPA           = Σ quality points ÷ Σ credit units
Grade scale    = A 5.0, B 4.0, C 3.0, D 2.0, E 1.0, F 0.0
```

### Screenshots

| Temperature conversion | Length conversion | CGPA summary | Course list (scrolled) |
| --- | --- | --- | --- |
| ![Temperature converter](app2_unit_converter/screenshots/converter_temperature.png) | ![Length converter](app2_unit_converter/screenshots/converter_length.png) | ![CGPA calculator](app2_unit_converter/screenshots/cgpa_calculator.png) | ![CGPA course list](app2_unit_converter/screenshots/cgpa_courses.png) |

The CGPA example uses four courses: CSC 301 (3 units, A), CSC 302 (3 units, B), CSC 305 (2 units, A) and CSC 309 (4 units, C) — 49 quality points ÷ 12 units = **4.08**.

### Run and test

```bash
cd app2_unit_converter
flutter pub get
flutter run
flutter test
```

`flutter test` runs **35 tests**:

- 18 unit tests for conversion logic and number formatting (`test/unit_converter_test.dart`)
- 8 unit tests for the grade scale and CGPA logic (`test/cgpa_test.dart`)
- 9 widget tests for both tabs, validation, state persistence and narrow-screen layout (`test/widget_test.dart`)

Full app notes are in [`app2_unit_converter/README.md`](app2_unit_converter/README.md).

---

## Repository structure

```text
tau-csc307-holiday-2410mss055/
├── README.md                        # This file
├── .gitignore                       # Root OS/editor ignores
├── app1_profile_card/               # App 1 (standalone Flutter project)
│   ├── assets/fonts/                # Archivo weights 400–900 + OFL licence
│   ├── lib/
│   ├── test/
│   ├── screenshots/                 # 3 PNGs
│   ├── android/ · ios/ · web/
│   ├── pubspec.yaml
│   └── README.md
└── app2_unit_converter/             # App 2 (standalone Flutter project)
    ├── assets/fonts/                # Archivo weights 400–900 + OFL licence
    ├── lib/
    ├── test/
    ├── screenshots/                 # 4 PNGs
    ├── android/ · ios/ · web/
    ├── pubspec.yaml
    └── README.md
```

## Testing summary

| App | Unit tests | Widget tests | Total |
| --- | ---: | ---: | ---: |
| App 1 — Profile Card | 0 | 4 | 4 |
| App 2 — Converter + CGPA | 26 | 9 | 35 |
| **Total** | **26** | **13** | **39** |

Bonus attempted: **unit and widget tests for App 2** (plus widget tests for App 1). Run them from each app folder with `flutter test`.

## Notes

- Both apps were built incrementally, with separate feature, fix, style, test and docs commits for each app. The Plum & Apricot redesign and the personalisation pass came after the first working version.
- No external packages are needed beyond the Flutter SDK and the packages generated by `flutter create`; both apps work offline. Archivo is bundled under the SIL Open Font License (`assets/fonts/OFL.txt`).
- The root folder of the submitted GitHub repository is `tau-csc307-holiday-2410mss055` (lowercase, slash removed from `24/10MSS055`), matching the assignment naming rule.
