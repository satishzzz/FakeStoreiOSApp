//
//  GetProductsUseCase.swift
//  Domain/UseCases
//
//  ANDROID EQUIVALENT: Same "UseCase" / "Interactor" pattern you already use —
//  a class with a single public method (`execute()` here, often `invoke()`
//  or `operator fun invoke()` on Android so you can call `getProductsUseCase()`
//  directly). One UseCase = one business action = Single Responsibility.
//
//  Why bother with a UseCase instead of calling the repository straight from
//  the ViewModel? Same reasons as Android:
//   1. If "get products" later needs business logic (e.g. filter out
//      out-of-stock items, sort by rating, combine 2 repositories), it goes
//      HERE, not in the ViewModel or Repository.
//   2. ViewModels stay thin and only orchestrate UI state.
//   3. Easy to unit test in isolation with a mock repository.
//
//  The `protocol` + concrete `final class` pair mirrors Android's
//  `interface GetProductsUseCase` + `class GetProductsUseCaseImpl` pattern
//  used for DI/mocking.
//

protocol GetProductsUseCaseProtocol {
    func execute() async throws -> [Product]
}

final class GetProductsUseCase: GetProductsUseCaseProtocol {

    // Constructor injection — same as Hilt/Koin injecting the repository
    // interface (not the concrete impl) into your Android UseCase.
    private let repository: ProductRepositoryProtocol

    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> [Product] {
        try await repository.getProducts()
    }
}
