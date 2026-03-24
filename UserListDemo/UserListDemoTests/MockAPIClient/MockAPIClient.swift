//
//  MockAPIClient.swift
//  UserListDemoTests
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation
@testable import UserListDemo

// MARK: - Unit Test Mock
final class MockAPIClient: APIClientProtocol {
    
    var result : Result<Data,Error>?
    
    func request<T>(url: URL) async throws -> T where T : Decodable {
        switch result {
        case .success(let data):
            return try JSONDecoder().decode(T.self, from: data)
        case .failure(let error):
            throw error
        case .none:
            fatalError()
        }
    }
}
