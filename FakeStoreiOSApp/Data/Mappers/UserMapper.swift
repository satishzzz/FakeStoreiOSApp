//
//  UserMapper.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 18/09/26.
//

enum UserMapper{
    static func toDomain(_ dto: UserDTO) -> UserProfile{
        UserProfile(
            id: dto.id,
            email: dto.email,
            username: dto.username,
            phone: dto.phone,
            firstName: dto.name.firstname,
            lastName: dto.name.lastname
        )
    }
}
