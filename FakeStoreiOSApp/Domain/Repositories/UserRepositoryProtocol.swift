//
//  UserRepositoryProtocol.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 17/09/26.
//

protocol UserRepositoryProtocol {
    func getUserProfile(id: Int) async throws -> UserProfile
}
