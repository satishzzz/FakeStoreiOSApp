//
//  UserProfile.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 17/09/26.
//

struct UserProfile: Codable, Equatable {
    let id: Int
    let email: String
    let username: String
    let phone: String
    let firstName: String
    let lastName: String
    var fullName: String { "\(firstName) \(lastName)" }
}
