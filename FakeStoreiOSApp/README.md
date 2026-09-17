# FakeStoreApp — iOS Clean Architecture + MVVM

Mirrors the Android structure: `data / domain / presentation (ui)`.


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
