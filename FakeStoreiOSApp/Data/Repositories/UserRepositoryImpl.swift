//
//  UserRepositoryImpl.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 18/09/26.
//

final class UserRepositoryImpl: UserRepositoryProtocol {
    private let apiClient: APIClientProtocol
    
    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }
    
    func getUserProfile(id: Int) async throws -> UserProfile {
            let dto: UserDTO = try await apiClient.request(.userProfile(id: id))
            return UserMapper.toDomain(dto)
        }
}
