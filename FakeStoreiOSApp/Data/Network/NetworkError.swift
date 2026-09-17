//
//  NetworkError.swift
//  Data/Network
//
//  ANDROID EQUIVALENT: A sealed class hierarchy like:
//    sealed class NetworkError : Exception() {
//        object InvalidUrl : NetworkError()
//        object InvalidResponse : NetworkError()
//        object DecodingFailed : NetworkError()
//        data class RequestFailed(val cause: Throwable) : NetworkError()
//    }
//
//  Swift's `enum` with associated values IS a sealed class — each case is
//  mutually exclusive and the compiler forces exhaustive `switch` handling,
//  same guarantee `sealed class` + `when` gives you in Kotlin.
//
//  Conforming to `LocalizedError` lets us provide a human-readable
//  `errorDescription`, similar to overriding `message` on a custom Exception.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingFailed
    case requestFailed(Error)   // wraps the underlying URLSession error, like `cause: Throwable`

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid server response"
        case .decodingFailed: return "Failed to decode response"
        case .requestFailed(let err): return err.localizedDescription
        }
    }
}
