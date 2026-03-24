//
//  UserRepository.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - Repository Protocol
protocol UserRepository {
    func fetchUsers() async throws -> [User]
}
