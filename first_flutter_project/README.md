# first_flutter_project - Flutter shopping app

The Sprint 4 mini project: a small shopping app built in Flutter that walks the whole path from a
new project to a localised, animated app. Six phases, each one visible in the code.

Built with Flutter 3.50.3 (Dart 3.14.3), Material 3, English and Arabic.

## Run it

```bash
flutter --version          # 3.50.3 or newer
flutter pub get
flutter gen-l10n           # regenerates lib/l10n/app_localizations*.dart from the ARB files
flutter run                # on an emulator or a connected device
flutter analyze            # No issues found
flutter test               # 6 tests, all passing
```

The captured output of each of those commands is in `docs/command-output/`, as text and as an image.

## What each phase delivers, and where it lives

| Phase | What it asks for | Where it is |
| --- | --- | --- |
| 1 Setup | Project created with the CLI, commands and Flutter version recorded | `docs/command-output/` (version, create, pub get, analyze, test) |
| 2 Stateless widgets | App bar "My First Project", two images in a row with a gap, a styled caption below, everything centred | `lib/screens/first_project_screen.dart` with `lib/widgets/first_project_image_row.dart` and `lib/widgets/styled_caption.dart` |
| 3 Stateful widget | MediaQuery-driven shopping screen: "Our Products", a PageView banner, a two-column GridView with an add-to-cart icon and a snack bar, five hot offers through ListView.builder, the whole page scrollable | `lib/screens/shopping_screen.dart` with `product_carousel.dart`, `product_card.dart`, `hot_offer_tile.dart`, `section_label.dart` |
| 4 Validation and navigation | Sign up form with four validated fields, a success dialog, then navigation to the shop | `lib/screens/sign_up_screen.dart` with `lib/utils/validators.dart` |
| 5 Animation | The sign up screen fades out while the shopping screen fades in | `lib/routes/fade_page_route.dart`, used on submit |
| 6 Localisation | Every displayed string from ARB files, English and Arabic, RTL supported | `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `l10n.yaml` |

The app opens on the sign up screen. The image and caption screen from phase 2 is one tap away, from
the picture icon in the app bar. The translate icon switches the whole app between English and Arabic
without a restart, and the layout mirrors in Arabic because the widgets use direction-aware padding
and start/end alignment.

## How it is put together

```
lib/
├── main.dart              entry point
├── app.dart               MaterialApp: theme, locales, font, starting screen
├── core/                  palette and the locale controller
├── data/catalog.dart      the products and the five hot offers
├── l10n/                  ARB files and the generated localisations
├── models/                Product and HotOffer, with their localised labels
├── routes/                the fade page route
├── screens/               sign up, shopping, first project
├── utils/validators.dart  the four field validators
└── widgets/               one widget per file: card, carousel, offer tile, section label, image row, caption
```

Decisions worth naming:

* **One widget per file**, as the brief requires, and no widget builds another widget's markup.
* **No hard-coded strings.** Every label, message, error and product name comes from the ARB files,
  and both files carry the same 37 keys. Unused entries were removed.
* **The Suwannaphum font is bundled** in `assets/fonts/` and set as the app font family, so it renders
  the same on every device instead of depending on a network fetch.
* **Validation is in one place** (`Validators`), so the form widgets stay thin and the rules are
  testable without a widget tree. `test/validators_test.dart` does exactly that.
* **The network image has an error builder** that falls back to a bundled asset, so the phase 2 screen
  still looks right with no connection.

## Honest notes

* The phase 1 screenshots are rendered from the real captured output in `docs/command-output/*.txt`
  rather than taken from a terminal window. The text next to each image is the actual output of the
  command; the image is that text on a terminal-style background. Nothing in them is invented.
* No emulator was available while building this, so there are no app screenshots of the running UI.
  The app is verified by `flutter analyze` (no issues) and `flutter test` (6 tests passing), both
  captured in `docs/command-output/`.
* The Android and iOS folders are the ones `flutter create` generated. Nothing in them was changed
  beyond the project name and organisation.
