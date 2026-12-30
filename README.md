# AgriHelper

> **Prototype 2025, projet archivé.** Ce dépôt n'évolue plus. Le diagnostic de maladies est simulé et trois pages sur quatre sont vides.

AgriHelper is a French-language Flutter prototype for agricultural support. The
main menu links to disease assistance, farm management, financial access, and
an agricultural marketplace.

## Current functionality

- **Assistant Maladies:** displays the bundled `assets/mock_photo.jpeg` sample
  when you select “Prendre une photo.” “Analyser la photo” waits two seconds
  and then shows a hard-coded potato late blight diagnosis and treatment. This
  is a mock flow; it does not capture a camera image or run an AI diagnosis.
- **Gestion Exploitation**, **Accès Financier**, and **Marché Agricole:** these
  pages are placeholders and are not implemented yet.

## Requirements and running

Install a Flutter SDK whose Dart version satisfies the `^3.6.0` constraint,
then from the repository root run:

```sh
flutter pub get
flutter run
```

To choose a connected device explicitly, use `flutter devices` to find its ID,
then run `flutter run -d <device-id>`.

## Development checks

```sh
flutter analyze
flutter test
```

## Project layout

- `lib/main.dart` — app theme and main navigation.
- `lib/pages/` — the four feature pages.
- `assets/mock_photo.jpeg` — sample image used by the disease-assistant mock.
- `pubspec.yaml` — SDK constraint, dependencies, and asset registration.
