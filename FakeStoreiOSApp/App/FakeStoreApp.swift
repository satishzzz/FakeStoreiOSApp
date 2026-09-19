//
//  FakeStoreApp.swift
//  App
//
//  ANDROID EQUIVALENT: This is your `MainActivity` + `Application` class
//  combined. `@main` marks the entry point (like the `<intent-filter>` with
//  MAIN/LAUNCHER in AndroidManifest.xml). `WindowGroup` is roughly your
//  Activity's single window/root Compose `setContent { }` call.
//
//  The DIContainer is created ONCE here at the app root — same as building
//  your Hilt `ApplicationComponent`/Koin's root module once in your
//  `Application.onCreate()` — and handed down to whatever screen is shown
//  first. Every other screen gets its dependencies through this same
//  container via the Router, so there's a single source of truth for
//  object graph construction (again, matching Hilt's singleton component
//  living at the Application scope).
//

import SwiftUI

@main
struct FakeStoreApp: App {
    private let container: DIContainer
    @StateObject private var router: AppRouter

    init() {
        let container = DIContainer()
        self.container = container
        _router = StateObject(wrappedValue: AppRouter(container: container))
    }

    var body: some Scene {
            WindowGroup {
                TabView {
                    ProductListView(
                        viewModel: container.makeProductListViewModel(),
                        router: router
                    )
                    .tabItem { Label("Products", systemImage: "bag") }

                    NavigationStack {
                        ProfileView(viewModel: container.makeProfileViewModel())
                    }
                    .tabItem { Label("Profile", systemImage: "person.circle") }
                }
            }
        }
}
