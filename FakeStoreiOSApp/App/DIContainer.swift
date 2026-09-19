//
//  DIContainer.swift
//  App
//
//  ANDROID EQUIVALENT: This plays the role of your Hilt/Koin DI modules
//  combined (`NetworkModule`, `RepositoryModule`, `UseCaseModule`) — but
//  hand-rolled with plain Swift instead of an annotation-processor-based
//  DI framework. iOS doesn't have an official Google-backed DI framework
//  like Hilt, so many teams either:
//    a) hand-roll a container like this (fine up to medium app size), or
//    b) adopt a 3rd-party DI lib (e.g. "Factory", "Swinject" — closer to Koin)
//
//  `lazy var` means the object is created only the FIRST time it's accessed,
//  then reused — same behavior as a `@Singleton` scoped Hilt binding.
//
//  Notice the layering mirrors your Android module structure exactly:
//    Data layer objects created first (apiClient, repository)
//      -> Domain layer objects built from them (useCases)
//        -> Presentation layer factories build ViewModels from useCases
//  This is Dependency Injection flowing "outside-in", same direction as
//  Clean Architecture's dependency rule (outer layers depend on inner ones,
//  never the reverse).
//

final class DIContainer {
    
    // MARK: - Data layer (equivalent of Hilt's @Provides in NetworkModule/RepositoryModule)
    private lazy var apiClient: APIClientProtocol = APIClient()
    
    private lazy var productRepository: ProductRepositoryProtocol =
    ProductRepositoryImpl(apiClient: apiClient)
    
    private lazy var userRepository: UserRepositoryProtocol =
    UserRepositoryImpl(apiClient: apiClient)
    
    
    
    // MARK: - Domain layer (equivalent of Hilt's UseCaseModule)
    private lazy var getProductsUseCase: GetProductsUseCase =
    GetProductsUseCase(repository: productRepository)
    
    func makeGetProductDetailUseCase() -> GetProductDetailUseCase {
        GetProductDetailUseCase(repository: productRepository)
    }
    private lazy var getUserProfileUseCase: GetUserProfileUseCase =
            GetUserProfileUseCase(repository: userRepository)
    
    // MARK: - Presentation layer factories
    // These are "factory methods" rather than `lazy var` because each screen
    // needs a FRESH ViewModel instance (e.g. two ProductDetail screens pushed
    // onto the stack need separate ViewModels with different productIds) —
    // same reason you use `@Provides` (not `@Singleton`) for ViewModels in Hilt.
    
    @MainActor
    func makeProductListViewModel() -> ProductListViewModel {
        ProductListViewModel(getProductsUseCase: getProductsUseCase)
    }
    
    @MainActor
    func makeProductDetailViewModel(productId: Int) -> ProductDetailViewModel {
        ProductDetailViewModel(productId: productId, getProductDetailUseCase: makeGetProductDetailUseCase())
    }
    
    // New: ViewModel factory
        @MainActor
        func makeProfileViewModel(userId: Int = 1) -> ProfileViewModel {
            ProfileViewModel(userId: userId, getUserProfileUseCase: getUserProfileUseCase)
        }
    
    // MARK: - Adding a new screen later (e.g. Cart, Categories, Login):
    // 1. Add its UseCase(s) under "Domain layer" above.
    // 2. Add its Repository under "Data layer" above (if it needs a new data source).
    // 3. Add a `make<Screen>ViewModel()` factory here.
    // Nothing above/below needs to change — this is what makes the
    // architecture scale cleanly, same as adding a new Hilt module on Android.
}
