//
//  GetUserProfileUseCase.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 17/09/26.
//

// Domain/UseCases/GetUserProfileUseCase.swift

final class GetUserProfileUseCase {
    private let repository: UserRepositoryProtocol

    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    func execute(id: Int) async throws -> UserProfile {
        try await repository.getUserProfile(id: id)
    }
}
