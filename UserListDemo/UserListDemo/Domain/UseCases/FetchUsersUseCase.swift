//
//  FetchUsersUseCase.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - UseCase
final class FetchUsersUseCase {
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func execute() async throws -> [User] {
        return try await userRepository.fetchUsers()
    }
}
