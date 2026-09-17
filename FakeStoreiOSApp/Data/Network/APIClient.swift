//
//  APIClient.swift
//  Data/Network
//
//  ANDROID EQUIVALENT: This is your Retrofit + OkHttp client setup, collapsed
//  into one generic function. `URLSession` is Apple's built-in HTTP client —
//  think of it as the platform's native OkHttp, no third-party lib needed.
//
//  `func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T` is
//  a GENERIC function, same idea as a generic Retrofit call helper:
//    suspend fun <T> request(endpoint: Endpoint): T
//  The caller specifies what `T` (e.g. `[ProductDTO]`) to decode into,
//  exactly like `Gson`/`Moshi` deserializing Retrofit responses — except
//  here it's Swift's built-in `JSONDecoder` (Codable), no external library.
//
//  `try await session.data(from: url)` is the direct analog of a `suspend`
//  network call — it suspends the calling Task without blocking a thread,
//  same guarantee coroutines give you with Dispatchers.IO.
//
//  We wrap in a protocol (`APIClientProtocol`) purely so we can inject a
//  MOCK APIClient in unit tests — same reason you inject a fake OkHttp
//  interceptor / MockWebServer on Android.
//

import Foundation

protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

final class APIClient: APIClientProtocol {

    // Injected so tests can pass a custom URLSession with a mocked
    // URLProtocol — equivalent to swapping OkHttpClient for a test client.
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        guard let url = endpoint.url else { throw NetworkError.invalidURL }

        do {
            // `await` suspends here — like `suspend fun` hitting the network.
            // No need for Dispatchers.IO; URLSession already runs off the main thread.
            let (data, response) = try await session.data(from: url)

            // Equivalent of checking `response.isSuccessful` in OkHttp.
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.invalidResponse
            }

            do {
                // JSONDecoder + Codable == Moshi/Gson/kotlinx.serialization equivalent.
                return try JSONDecoder().decode(T.self, from: data)
            } catch {
                throw NetworkError.decodingFailed
            }
        } catch let error as NetworkError {
            throw error
        } catch {
            // Catches things like no internet connection (URLError), same as
            // catching IOException from OkHttp.
            throw NetworkError.requestFailed(error)
        }
    }
}
