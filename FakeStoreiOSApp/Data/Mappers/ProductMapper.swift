//
//  ProductMapper.swift
//  Data/Mappers
//
//  ANDROID EQUIVALENT: Your `fun ProductDto.toDomain(): Product` extension
//  function (often in `data/mapper/ProductMapper.kt`). Same job here: convert
//  the network-shaped DTO into the clean Domain entity.
//
//  Using a Swift `enum` with only static functions (no cases) is a common
//  pattern for "namespaced utility functions" — similar to a Kotlin
//  `object ProductMapper { fun toDomain(dto: ProductDto): Product }`.
//

enum ProductMapper {
    static func toDomain(_ dto: ProductDTO) -> Product {
        Product(
            id: dto.id,
            title: dto.title,
            price: dto.price,
            description: dto.description,
            category: dto.category,
            imageURL: dto.image,          // field renamed: `image` -> `imageURL`
            rating: dto.rating.rate,        // flattening nested RatingDTO into Product
            ratingCount: dto.rating.count
        )
    }
}
