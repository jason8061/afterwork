# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project state

`craft_proof` is a Flutter application scaffold that has moved past the default `flutter create` layout: the `lib/` directory has been split into `bloc`, `data`, `routers`, `screens`, and `services`, establishing a **layered-by-type** architecture (see "Project structure" below). These folders may still be empty or lightly populated — treat the structure itself, not necessarily existing file contents, as the source of truth for where new code goes.

[lib/main.dart](lib/main.dart) may still be the counter demo unless it has already been rewired to bootstrap the new structure (e.g. providing cubits, setting up the router) — verify before assuming either way.

There is no state management, routing, or networking convention documented prior to this file. This document is establishing those conventions; if you add a feature that doesn't fit the pattern below, say so and confirm the approach rather than silently deviating from it.

The directory is **not a git repository**. There is no remote, no branches, and no history to consult.

## Project structure

```
lib/
├── bloc/       # BLoC/Cubit state management
├── data/       # Models, repositories, and data sources
├── routers/    # App routing / navigation configuration
├── screens/    # UI pages, one per route
├── services/   # Cross-cutting services (API clients, storage, platform integrations)
└── main.dart   # App entry point
```

This is a **layered-by-type**, not feature-first, layout: a single feature's cubit, screen, and repository live in their respective type folders rather than a shared feature folder. Follow these conventions unless told otherwise:

- **bloc/** — one Cubit (or Bloc) per feature: `<feature>_cubit.dart` + `<feature>_state.dart`, classes `<Feature>Cubit` / `<Feature>State`. Use Bloc's `Cubit<State>` pattern unless a feature genuinely needs event-driven `Bloc<Event, State>`.
- **data/** — models and repositories/data sources. As this grows, split into `data/models/`, `data/repositories/`, `data/sources/` (local/remote) rather than leaving it flat.
- **routers/** — the single source of truth for the route table. Screens are imported from `screens/`; don't define routes inline inside screens.
- **screens/** — one file per route/page: `<feature>_screen.dart`, widget `<Feature>Screen`. Screens consume state via `BlocBuilder`/`BlocConsumer`, they don't hold business logic themselves.
- **services/** — stateless-ish helpers used across features (API/HTTP clients, local storage wrappers, platform channels). Cubits call into services; screens should not call services directly.

When you add the first files to any of these folders, confirm this breakdown matches intent — it's easy to silently drift toward feature-first once a folder gets crowded.

## Commands

```sh
flutter pub get                    # after any pubspec.yaml change
flutter run                        # runs on the default connected device
flutter run -d chrome              # or: windows, android, ios, macos, linux
flutter analyze                    # lint + static analysis (flutter_lints 6.0)
dart format .                      # formatter
flutter test                       # all tests
flutter test test/widget_test.dart # single file
flutter test --name "Counter increments"  # single test by name substring
flutter build apk|ios|web|windows|macos|linux
```

## Toolchain

Flutter 3.44.8 / Dart 3.12.2 (stable). `pubspec.yaml` pins `sdk: ^3.12.2`, so the project will not resolve on older Dart.

`lib/main.dart` (and any code following its lead) uses **Dart dot-shorthand syntax** for enum/static-member access where the type is inferred — `colorScheme: .fromSeed(...)`, `mainAxisAlignment: .center`. This is valid modern Dart, not a typo or a broken edit; do not "fix" it back to `ColorScheme.fromSeed` / `MainAxisAlignment.center`, and prefer matching it in new code.

## Assets

`assets/icons/craftproof-icon.png` exists on disk but is **not declared** in `pubspec.yaml` — the `flutter: assets:` section is still commented out. Loading it at runtime will throw until the declaration is added:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/icons/
```

It is also not wired up as a launcher icon on any platform; the six platform directories (`android`, `ios`, `web`, `windows`, `macos`, `linux`) all carry default Flutter branding.

## Platforms

All six platforms are scaffolded. Any change to native config (permissions, app display name, bundle/application ID, launcher icons, signing) must be applied per-platform — there is no shared config layer.

`.metadata` marks `lib/main.dart` and `ios/Runner.xcodeproj/project.pbxproj` as unmanaged, so `flutter migrate` will leave them alone on future SDK upgrades.