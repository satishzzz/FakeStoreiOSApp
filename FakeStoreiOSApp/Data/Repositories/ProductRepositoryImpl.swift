//
//  ProductRepositoryImpl.swift
//  Data/Repositories
//
//  ANDROID EQUIVALENT: `class ProductRepositoryImpl(private val api: ProductApi)
//  : ProductRepository { ... }` — the concrete implementation of the Domain
//  layer's `ProductRepositoryProtocol` interface.
//
//  This is the ONLY class that knows about both `APIClientProtocol` (Data
//  layer networking) and `Product`/`ProductRepositoryProtocol` (Domain layer).
//  It bridges the two: fetch DTOs, map to domain entities, return domain
//  entities. If you later add a local cache (Room equivalent = Core Data /
//  SwiftData), it would also live here — "check cache first, else hit
//  network" logic, exactly like a typical Android repository pattern.
//

final class ProductRepositoryImpl: ProductRepositoryProtocol {

    // Depends on the PROTOCOL, not the concrete APIClient — same DI
    // principle as injecting `ProductApi` interface via Retrofit/Hilt.
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }

    func getProducts() async throws -> [Product] {
        let dtos: [ProductDTO] = try await apiClient.request(.products)
        // .map here is identical to Kotlin's `.map { it.toDomain() }`
        return dtos.map(ProductMapper.toDomain)
    }

    func getProductDetail(id: Int) async throws -> Product {
        let dto: ProductDTO = try await apiClient.request(.productDetail(id: id))
        return ProductMapper.toDomain(dto)
    }
}
