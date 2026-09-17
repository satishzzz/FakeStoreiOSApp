//
//  ProductRepositoryProtocol.swift
//  Domain/Repositories
//
//  ANDROID EQUIVALENT: `interface ProductRepository` defined inside your
//  `domain` module. Swift's `protocol` == Kotlin's `interface`.
//
//  The Domain layer defines the CONTRACT only. It has no idea whether the
//  implementation hits Retrofit, Room, or a fake in-memory list — same idea
//  as Clean Architecture on Android where `domain` never depends on `data`.
//  The `data` module implements this protocol (see Data/Repositories/ProductRepositoryImpl.swift).
//
//  `async throws -> [Product]` is the Swift equivalent of Kotlin's
//  `suspend fun getProducts(): List<Product>` where errors are thrown instead
//  of wrapped in a sealed `Result` class (though you could use Swift's
//  `Result<T, Error>` type too if you prefer explicit success/failure).
//

protocol ProductRepositoryProtocol {
    func getProducts() async throws -> [Product]
    func getProductDetail(id: Int) async throws -> Product
}
