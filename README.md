### Handpickd Home Page

## Approach

- **State management**: Uses `flutter_bloc` with a simple `HomeCubit` and `HomeState` variants to manage product loading and filtering.
- **Data source**: Products are loaded from `assets/data/data.json` via a `ProductRepository` abstraction. Models use `json_serializable` for generated mapping.
- **Assets-first UI**: Uses `flutter_gen` to generate strongly-typed accessors for images, icons, and fonts under `lib/gen/`.
- **Responsive layout**: `flutter_screenutil` initializes with a design size of 393x847 to adapt paddings, font sizes, and radii across devices.
- **Styling**: Typography helpers live under `lib/utils/`, with custom fonts `Kalam` and `Gilroy` configured in `pubspec.yaml`.

## Assumptions

- **Offline mock data**: The app reads local JSON; no network calls are performed.
- **Static categories**: Category chips on the home screen are predefined in `HomePage` and filter via product `tags`.
- **Generated code in repo**: Generated files (e.g., `lib/gen/*`, `product.g.dart`) are checked in for convenience; re-generation steps are included below if you change models or assets.
- **Flutter/Dart version**: Project targets Dart SDK `^3.9.2` (Flutter compatible with this Dart version).

## Project Structure (high level)

- `lib/`
  - `data/` — models, repositories, and JSON parsing
  - `domain/` — Cubits and states
  - `presentation/` — views and screen widgets
  - `widgets/` — reusable UI components
  - `utils/` — typography and extensions
  - `gen/` — code-generated asset accessors (flutter_gen)
- `assets/` — images, icons, fonts, and mock data

## Prerequisites

- Flutter SDK installed and on PATH. Verify with:

```bash
flutter --version
```

- Xcode (for iOS) and/or Android Studio + Android SDK (for Android).

## Setup Steps

1. Install dependencies

```bash
flutter pub get
```

2. Generate code (only needed if you modify models or assets)

- Run JSON and asset code generation:

```bash
dart run build_runner build --delete-conflicting-outputs
```

This ensures `product.g.dart` is up to date and `flutter_gen` outputs live under `lib/gen/` as configured in `pubspec.yaml`.

3. Run on a device/simulator

```bash
flutter run
```

Platform-specific examples:

- iOS: `flutter run -d ios`
- Android: `flutter run -d android`

## Useful Scripts

- `asset_gen.sh`: Helper for regenerating asset accessors if you prefer a script over the command above.

## Troubleshooting

- **Missing generated files**: Run `dart run build_runner build --delete-conflicting-outputs`.
- **Asset not found at runtime**: Ensure the asset path exists and is declared under `flutter.assets` in `pubspec.yaml`, then run `flutter pub get`.
- **Font not applied**: Confirm the family names (`Kalam`, `Gilroy`) in `pubspec.yaml` match usages in code and hot-restart the app.
