//
//  MockUserRepositoryImplement.swift
//  UserListDemoTests
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation
@testable import UserListDemo

final class MockUserRepositoryImplement: UserRepository {
    var usersToReturn = [User]()
    var errorToThrow : Error?
    
    func fetchUsers() async throws -> [UserListDemo.User] {
        if let error = self.errorToThrow {
            throw error
        }
        return usersToReturn
    }
}
