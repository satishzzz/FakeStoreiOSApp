//
//  ProductListView.swift
//  Presentation/ProductList
//
//  ANDROID EQUIVALENT: Your `@Composable fun ProductListScreen(viewModel: ...)`.
//  SwiftUI's `View` struct IS a Composable function, just expressed as a
//  struct with a computed `body` property instead of a function.
//
//    Jetpack Compose                          SwiftUI
//    ---------------------------------------  -------------------------------
//    @Composable fun Screen()                 struct View: View { var body }
//    remember { viewModel }                   @StateObject
//    LaunchedEffect(Unit) { vm.load() }        .task { await vm.load() }
//    LazyColumn { items(list) { ... } }        List(items) { item in ... }
//    NavController.navigate("detail/$id")      router.navigateToDetail(id)
//    NavHost + composable("detail/{id}")       .navigationDestination(for:)
//
//  `@StateObject` creates+owns the ViewModel for this View's lifetime (like
//  `viewModel()` factory in Compose using `remember`). Child views that just
//  need to OBSERVE (not own) would use `@ObservedObject` instead.
//

import SwiftUI
import Kingfisher

struct ProductListView: View {
    // @StateObject = this View OWNS the ViewModel's lifecycle (created once,
    // survives recomposition/redraws) — same guarantee as Compose's
    // `viewModel()` helper backed by ViewModelStore.
    @StateObject private var viewModel: ProductListViewModel

    // Router handles navigation — kept separate from the ViewModel so the
    // ViewModel doesn't need to know about SwiftUI Views (same reason your
    // Android ViewModel exposes a "navigate to detail" event/SharedFlow
    // instead of holding a NavController directly).
    @ObservedObject private var router: AppRouter

    init(viewModel: ProductListViewModel, router: AppRouter) {
        _viewModel = StateObject(wrappedValue: viewModel)
        _router = ObservedObject(wrappedValue: router)
    }

    var body: some View {
        // NavigationStack == Android's NavHost/NavController container.
        NavigationStack(path: $router.path) {
            Group {
                if viewModel.isLoading {
                    LoadingView()
                } else if let error = viewModel.errorMessage {
                    ErrorStateView(message: error) {
                        Task { await viewModel.loadProducts() }
                    }
                } else {
                    // List == LazyColumn. SwiftUI recycles rows automatically,
                    // same as LazyColumn's built-in recycling (no manual
                    // RecyclerView.Adapter/ViewHolder needed on either platform).
                    List(viewModel.products) { product in
                        Button {
                            router.navigateToDetail(productId: product.id)
                        } label: {
                            ProductRow(product: product)
                        }
                    }
                }
            }
            .navigationTitle("Products")
            // Declares: "when path contains an Int, push this destination."
            // Equivalent to a `composable("detail/{id}")` route destination.
            .navigationDestination(for: Int.self) { productId in
                router.makeProductDetailView(productId: productId)
            }
            // `.task` == `LaunchedEffect(Unit) { }` — runs once when the
            // view first appears, and auto-cancels if the view disappears
            // before it finishes (structured concurrency, same idea as
            // coroutine scope cancellation tied to Compose lifecycle).
            .task { await viewModel.loadProducts() }
        }
    }
}

// Small private row view — equivalent to a private @Composable row function
// used only inside this file (e.g. `@Composable private fun ProductRow(...)`).
private struct ProductRow: View {
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            // AsyncImage == Coil's `AsyncImage`/`rememberAsyncImagePainter`.
            // Built into SwiftUI, no third-party image-loading lib required
            // for basic use cases.
//            AsyncImage(url: URL(string: product.imageURL)) { image in
//                image.resizable().aspectRatio(contentMode: .fit)
//            } placeholder: {
//                ProgressView()
//            }
//            .frame(width: 50, height: 50)
            // In ProductDetailView.swift:
            KFImage(URL(string: product.imageURL))
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)

            VStack(alignment: .leading) {
                Text(product.title).font(.subheadline).lineLimit(2)
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}
