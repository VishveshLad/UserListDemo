//
//  UserRepositoryImplement.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - Repository Implement
final class UserRepositoryImplement: UserRepository {
    private let apiClient: APIClientProtocol
    
    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchUsers() async throws -> [User] {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            throw APIError.invalidURL
        }
        
        let dto: [UserDTO] = try await apiClient.request(url: url)
        return dto.map { $0.toDomain() }
    }
}
