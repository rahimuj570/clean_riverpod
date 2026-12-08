# Notice 101

A single-screen Flutter notice board built with **Clean Architecture**, **Riverpod**, **`get_it`**, **`go_router`**, and **`easy_localization`** (English & Bangla).

## Features
- **Single-screen notice board** with pull-to-refresh and 5-second skeleton loading state (`skeletonizer`).
- **Clear unread hierarchy** without color alone (bold title, `New` pill badge with dot, tinted icon box, stronger border; read notices fade back).
- **Expand in place** to read the full notice and open optional attachment links (`url_launcher`).
- **Optimistic mark-as-read & Mark all read** with double-tap protection and kind rollback + `RETRY` snackbar on failure.
- **Persistent read state** saved in `SharedPreferences` across app restarts.
- **Filters:** `All`, `Unread` (with live badge count + `"You're all caught up"` empty state), `Exams`, `Classes`, and `General`.
- **Swipe to toggle read/unread** with an `UNDO` snackbar.
- **Light & Dark theme** using theme extensions (`AppColors`, `AppSpacing`) and **EN / বাংলা** language toggle.

## How to Run
```bash
flutter pub get
flutter run
```

### Run Analyzer & Tests
```bash
flutter analyze
flutter test
```

## Architecture & Key Decisions
- **Feature-first Clean Architecture:**
  ```text
  lib/
    core/
      di/         # get_it service locator
      router/     # go_router single-route config
      theme/      # Light/Dark ThemeData, AppColors, AppSpacing, ThemeModeNotifier
    features/notices/
      domain/     # Pure Dart entities (Notice, NoticeCategory) & NoticeRepository interface
      data/       # NoticeModel, NoticeLocalDataSource, MockNoticeApi, NoticeRepositoryImpl
      presentation/ # NoticesState, NoticesNotifier, NoticesScreen & widgets
  ```
- **Strict layer boundary:** Presentation screens and notifiers only depend on `domain/` and resolve `NoticeRepository` via `get_it` — they never import `data/`.
- **Raw Riverpod (`NotifierProvider`) & plain immutable models:** Kept intentionally free of `build_runner` code generation so every file is small, explicit, and easy to follow.
- **Mock API:** Uses a lightweight `MockNoticeApi` reading `assets/data/notices.json` with a 5-second load delay, in-memory read state, and `SharedPreferences` persistence.

## What Was Simplified / Cut
- Skipped `riverpod_generator` and `freezed` code generation in favor of plain `NotifierProvider` and hand-written immutable classes.
- Used a plain `MockNoticeApi` class instead of a custom Dio `HttpClientAdapter` to keep the data layer minimal.

## With More Time
- Add widget tests covering filter chips, expand-in-place animation, and empty/error views.
- Add relative time formatting (e.g., `"2 h ago"`) and notice search.
- Connect `NoticeRepositoryImpl` to a real REST backend via `Dio` with pagination.
