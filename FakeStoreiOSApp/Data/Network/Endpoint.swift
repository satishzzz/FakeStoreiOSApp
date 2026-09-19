//
//  Endpoint.swift
//  Data/Network
//
//  ANDROID EQUIVALENT: This replaces Retrofit's `@GET("products")` interface
//  annotations. Since iOS has no annotation-processing code generator like
//  Retrofit, we build the URL manually via an enum instead:
//
//    interface ProductApi {
//        @GET("products") suspend fun getProducts(): List<ProductDTO>
//        @GET("products/{id}") suspend fun getProduct(@Path("id") id: Int): ProductDTO
//    }
//
//  becomes an enum where each `case` = one Retrofit method, and `.url`
//  computes the equivalent of Retrofit's URL construction.
//
//  Base URL is hardcoded here for simplicity — in a bigger app, pull this
//  from an `AppConfig`/`.xcconfig` per environment (dev/staging/prod), same
//  as you'd use Gradle build variants / BuildConfig fields on Android.
//

import Foundation

enum Endpoint {
    case products
    case productDetail(id: Int)
    case userProfile(id: Int)

    private var baseURL: String { "https://fakestoreapi.com" }

    var url: URL? {
        switch self {
        case .products:
            return URL(string: "\(baseURL)/products")
        case .productDetail(let id):
            return URL(string: "\(baseURL)/products/\(id)")
        case .userProfile(let id):
            return URL(string: "\(baseURL)/users/\(id)")
        }
    }
}
