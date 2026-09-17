//
//  AppRouter.swift
//  Common/Navigation
//
//  ANDROID EQUIVALENT: Your `NavHostController` + a small wrapper class that
//  centralizes "how do I get to screen X" logic (some teams call this a
//  `Navigator`/`AppNavigator`). Instead of a String-based nav graph
//  ("detail/{id}") like Jetpack Navigation, SwiftUI's `NavigationStack` uses
//  a type-safe `NavigationPath` — you push a value (here, an `Int` productId)
//  and declare which View to show for that type via `.navigationDestination`.
//
//  This class also acts as a mini navigation-level "Screen Factory" —
//  similar to how you might inject a `ViewModelProvider.Factory` per screen
//  on Android, `makeProductDetailView` builds the next screen's ViewModel via
//  the shared DIContainer so every screen gets its dependencies wired
//  correctly no matter how it was navigated to.
//

import Combine
import SwiftUI

final class AppRouter: ObservableObject {
    // `path` drives the navigation stack — pushing to it is like calling
    // `navController.navigate(...)`; popping is like `navController.popBackStack()`.
    @Published var path = NavigationPath()

    private let container: DIContainer

    init(container: DIContainer) {
        self.container = container
    }

    func navigateToDetail(productId: Int) {
        path.append(productId)   // pushes productId (Int) onto the nav stack
    }

    // Builds the next screen + its ViewModel via DI — this is where the
    // "screen" and its "dependencies" get wired together, same job your
    // Android NavGraph + Hilt module does together.
    @ViewBuilder
    func makeProductDetailView(productId: Int) -> some View {
        ProductDetailView(viewModel: container.makeProductDetailViewModel(productId: productId))
    }
}
