//
//  Product.swift
//  Domain/Entities
//
//  ANDROID EQUIVALENT: This is your `data class Product(...)` that lives in the
//  `domain/model` package. It is PURE Kotlin/Swift — no Retrofit/DTO annotations,
//  no Room @Entity, no Android/UIKit/SwiftUI imports. The Domain layer must never
//  import Foundation-networking or SwiftUI so it stays 100% framework-agnostic
//  and reusable (e.g. you could reuse this in a watchOS app / unit tests).
//
//  `Identifiable` is just so SwiftUI's `List(items)` can loop without manually
//  specifying `id:` — similar to how Compose's `LazyColumn` needs a `key`.
//  `Equatable` lets SwiftUI diff old vs new state automatically (like Compose
//  recomposition skipping when data class equals() returns true).
//

struct Product: Identifiable, Equatable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let imageURL: String
    let rating: Double
    let ratingCount: Int
}
