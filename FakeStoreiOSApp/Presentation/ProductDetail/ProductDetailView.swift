//
//  ProductDetailView.swift
//  Presentation/ProductDetail
//
//  ANDROID EQUIVALENT: `@Composable fun ProductDetailScreen(viewModel: ...)`.
//  ScrollView here == Compose's `Column` wrapped in `verticalScroll()`.
//

import SwiftUI

struct ProductDetailView: View {
    @StateObject private var viewModel: ProductDetailViewModel

    init(viewModel: ProductDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ScrollView {
            if viewModel.isLoading {
                LoadingView()
            } else if let error = viewModel.errorMessage {
                ErrorStateView(message: error) {
                    Task { await viewModel.loadDetail() }
                }
            } else if let product = viewModel.product {
                VStack(alignment: .leading, spacing: 12) {
                    AsyncImage(url: URL(string: product.imageURL)) { image in
                        image.resizable().aspectRatio(contentMode: .fit)
                    } placeholder: { ProgressView() }
                        .frame(height: 250)
                        .frame(maxWidth: .infinity)

                    Text(product.title).font(.title2).bold()
                    Text("$\(product.price, specifier: "%.2f")").font(.headline)
                    Text("⭐ \(product.rating, specifier: "%.1f") (\(product.ratingCount) reviews)")
                        .font(.caption).foregroundColor(.secondary)
                    Text(product.description).font(.body)
                }
                .padding()
            }
        }
        .navigationTitle("Details")
        // Fires once when this screen first appears — like LaunchedEffect(Unit).
        .task { await viewModel.loadDetail() }
    }
}
