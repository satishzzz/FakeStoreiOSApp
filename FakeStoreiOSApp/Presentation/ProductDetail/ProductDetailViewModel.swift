//
//  ProductDetailViewModel.swift
//  Presentation/ProductDetail
//
//  ANDROID EQUIVALENT: `class ProductDetailViewModel(
//      savedStateHandle: SavedStateHandle,   // to read the nav arg "productId"
//      private val getProductDetailUseCase: GetProductDetailUseCase
//  ) : ViewModel()`
//
//  Here, `productId` is passed straight into the initializer by the
//  DIContainer/Router when the screen is constructed (see AppRouter.swift),
//  which plays the same role as reading it from `SavedStateHandle` off the
//  nav-graph arguments on Android.
//

import Combine
import Foundation

@MainActor
final class ProductDetailViewModel: ObservableObject {
    @Published private(set) var product: Product?
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let getProductDetailUseCase: GetProductDetailUseCaseProtocol
    private let productId: Int

    init(productId: Int, getProductDetailUseCase: GetProductDetailUseCaseProtocol) {
        self.productId = productId
        self.getProductDetailUseCase = getProductDetailUseCase
    }

    func loadDetail() async {
        isLoading = true
        errorMessage = nil
        do {
            product = try await getProductDetailUseCase.execute(id: productId)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
