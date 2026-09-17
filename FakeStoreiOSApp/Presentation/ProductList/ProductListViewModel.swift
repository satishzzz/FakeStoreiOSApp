//
//  ProductListViewModel.swift
//  Presentation/ProductList
//
//  ANDROID EQUIVALENT: Your `class ProductListViewModel : ViewModel()` with
//  `StateFlow`/`LiveData` properties. Here's the direct mapping:
//
//    Kotlin/Android                          Swift/iOS
//    --------------------------------------  --------------------------------
//    class X : ViewModel()                   final class X: ObservableObject
//    private val _state = MutableStateFlow   @Published private(set) var state
//    viewModelScope.launch { }               Task { } / triggered by `.task {}`
//    Dispatchers.Main (for state updates)    @MainActor on the whole class
//    collectAsState() in Compose             @StateObject / @ObservedObject in SwiftUI
//
//  `@MainActor` on the class guarantees every property mutation happens on
//  the main thread — same safety net as collecting a StateFlow with
//  Dispatchers.Main in Android, just enforced by the compiler instead of
//  by convention.
//
//  `@Published` is what makes SwiftUI redraw the View automatically when
//  these properties change — the direct equivalent of `StateFlow` being
//  collected by Compose's `collectAsStateWithLifecycle()`.
//
//  `private(set)` means the UI (View) can READ these properties but only
//  this ViewModel can WRITE them — same as Android's convention of exposing
//  `val state: StateFlow<T> = _state.asStateFlow()` (public read-only,
//  private mutable backing field).
//

import Combine
import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {

    // Published state — SwiftUI's View observes these and re-renders on change.
    @Published private(set) var products: [Product] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    // Constructor-injected UseCase (protocol, not concrete type) — same as
    // Hilt injecting `GetProductsUseCase` into an Android ViewModel's
    // constructor.
    private let getProductsUseCase: GetProductsUseCaseProtocol

    init(getProductsUseCase: GetProductsUseCaseProtocol) {
        self.getProductsUseCase = getProductsUseCase
    }

    // Called from the View via `.task { await viewModel.loadProducts() }`.
    // This is the direct equivalent of:
    //   fun loadProducts() = viewModelScope.launch {
    //       _isLoading.value = true
    //       try { _products.value = getProductsUseCase() }
    //       catch (e: Exception) { _errorMessage.value = e.message }
    //       _isLoading.value = false
    //   }
    func loadProducts() async {
        isLoading = true
        errorMessage = nil
        do {
            products = try await getProductsUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
