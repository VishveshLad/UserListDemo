//
//  UserDTO.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - DTO
struct UserDTO: Codable {
    let id: Int
    let name: String
    let email: String
}

// MARK: - Mapper
extension UserDTO {
    func toDomain() -> User {
        return User(id: id, name: name, email: email)
    }
}
