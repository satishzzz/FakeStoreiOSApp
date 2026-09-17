//
//  GetProductDetailUseCase.swift
//  Domain/UseCases
//
//  Same pattern as GetProductsUseCase, just parameterized by `id` — like
//  `class GetProductDetailUseCase(private val repo: ProductRepository) {
//       suspend operator fun invoke(id: Int): Product = repo.getProductDetail(id)
//   }` on Android.
//

protocol GetProductDetailUseCaseProtocol {
    func execute(id: Int) async throws -> Product
}

final class GetProductDetailUseCase: GetProductDetailUseCaseProtocol {
    private let repository: ProductRepositoryProtocol

    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }

    func execute(id: Int) async throws -> Product {
        try await repository.getProductDetail(id: id)
    }
}
