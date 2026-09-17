# FakeStoreApp — iOS Clean Architecture + MVVM

Mirrors the Android structure: `data / domain / presentation (ui)`.

## ⚠️ Important: this zip contains SOURCE FILES, not a compiled `.xcodeproj`

Xcode project files (`.xcodeproj`) are binary-ish plist bundles that Xcode
itself generates and maintains — they aren't safely hand-authored outside
Xcode (similar to how you wouldn't hand-edit Android Studio's `.iml` files).
So instead of risking a corrupted project file, this zip gives you all the
`.swift` source files, correctly organized into folders, ready to drag into
a fresh Xcode project. This takes about 2 minutes:

## Setup (one-time, ~2 min)

1. Open **Xcode** → **File → New → Project**
2. Choose **iOS → App**
   - Product Name: `FakeStoreApp`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Uncheck "Use Core Data" / "Include Tests" (or leave tests checked if you want)
3. Once the project is created, **delete** the default `ContentView.swift`
   that Xcode auto-generates (keep `FakeStoreAppApp.swift` for now, we'll
   delete it too once we drag ours in — or just overwrite it).
4. In Finder, drag the folders from this zip's `FakeStoreApp/` directory
   (`App`, `Domain`, `Data`, `Presentation`, `Common`) into your Xcode
   project navigator, **dropping them at the top level of the project**
   (same visual spot as where `ContentView.swift` was).
   - When the dialog appears, make sure **"Copy items if needed"** is
     checked and **"Create groups"** is selected (not "folder references").
5. Delete the auto-generated `FakeStoreAppApp.swift` (with the `@main` you
   don't need) — our `App/FakeStoreApp.swift` already has `@main`.
6. Build & Run (⌘R) on any simulator — that's it, no third-party
   dependencies (SPM/CocoaPods) required. Everything uses only Apple's
   built-in frameworks (SwiftUI + Foundation + URLSession).

## Folder → Layer mapping (same as your Android app)

| Folder | Android equivalent | Purpose |
|---|---|---|
| `Domain/` | `domain` module | Entities, Repository protocols (interfaces), UseCases. Zero framework imports. |
| `Data/` | `data` module | DTOs, API client, Repository implementations, DTO→Domain mappers. |
| `Presentation/` | `ui` / `presentation` module | SwiftUI Views + ViewModels, one folder per screen. |
| `Common/` | `core`/`common` module | Shared navigation (Router) and reusable UI components. |
| `App/` | `di` + `MainActivity`/`Application` | Composition root — builds the dependency graph and launches the first screen. |

## Adding your next screen (e.g. "Categories")

1. `Domain/UseCases/GetCategoriesUseCase.swift` (+ repository method if new data)
2. `Data/Repositories/...` — add the method to `ProductRepositoryImpl` (or a
   new `CategoryRepositoryImpl` if it's a separate domain)
3. `Presentation/Categories/CategoriesViewModel.swift` +
   `Presentation/Categories/CategoriesView.swift`
4. Add a `makeCategoriesViewModel()` factory method to `App/DIContainer.swift`
5. Wire navigation in `Common/Navigation/AppRouter.swift`

No existing file needs to change beyond step 4/5 — that's the scalability
win of this architecture, same as adding a new Hilt module + NavGraph
destination on Android.

## Every file is heavily commented

Each `.swift` file has a comment block at the top mapping the iOS/Swift
concept to its direct Android/Kotlin equivalent (e.g. `async/await` ↔
coroutines, `@Published` ↔ `StateFlow`, `protocol` ↔ `interface`,
`@StateObject` ↔ `viewModel()` in Compose) — read these first, they explain
the "why" behind each pattern.
