//
//  ProductDTO.swift
//  Data/DTOs
//
//  ANDROID EQUIVALENT: Your Moshi/Gson `data class ProductDto` with
//  `@Json(name = "...")` annotations, living in `data/remote/dto`.
//
//  `Decodable` (part of Swift's `Codable` protocol) is the built-in
//  equivalent of `@Serializable` / Moshi's generated adapters — the
//  compiler auto-generates the JSON parsing code for any struct that
//  conforms to it, AS LONG AS property names match the JSON keys exactly.
//  (If they didn't match, you'd add a `CodingKeys` enum — the Swift
//  equivalent of `@Json(name = "some_key")`.)
//
//  IMPORTANT (same rule as Android): DTOs never leak outside the `Data`
//  layer. They get mapped to the `Product` domain entity immediately
//  (see Mappers/ProductMapper.swift) so that if FakeStore API ever renames
//  a field, only this file + the mapper need to change — ViewModels and
//  Views never see this type.
//

import Foundation

struct ProductDTO: Decodable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
    let rating: RatingDTO
}

struct RatingDTO: Decodable {
    let rate: Double
    let count: Int
}
