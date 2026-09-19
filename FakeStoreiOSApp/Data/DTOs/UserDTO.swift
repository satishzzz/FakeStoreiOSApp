//
//  UserDTO.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 18/09/26.
//

struct UserDTO: Codable {
    let id: Int
    let email: String
    let username: String
    let phone: String
    let name: NameDTO
}

struct NameDTO: Codable {
    let firstname: String
    let lastname: String
}
