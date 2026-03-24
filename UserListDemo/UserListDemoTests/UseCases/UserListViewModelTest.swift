//
//  UserListViewModelTest.swift
//  UserListDemoTests
//
//  Created by Vishvesh Lad on 24/03/26.
//

import XCTest
@testable import UserListDemo

@MainActor
final class UserListViewModelTest: XCTestCase {
    
    private var mockRepositoryImplement: MockUserRepositoryImplement!
    private var viewModel: UserListViewModel!
    
    override func setUp() {
        super.setUp()
        mockRepositoryImplement = MockUserRepositoryImplement()
        viewModel = UserListViewModel(useCase: FetchUsersUseCase(userRepository: mockRepositoryImplement!))
    }

    override func tearDown() {
        mockRepositoryImplement = nil
        viewModel = nil
        super.tearDown()
    }
    
    func test_userList_success_load() async  {
        mockRepositoryImplement.usersToReturn = [User(id: 1, name: "Vishvesh", email: "vishvesh@gmail.com")]
        await viewModel.LoadUsers()
        XCTAssertEqual(viewModel.users.count, 1)
    }
    
    func test_userList_empty_load() async  {
        mockRepositoryImplement.usersToReturn = []
        await viewModel.LoadUsers()
        XCTAssertEqual(viewModel.users.count, 0)
    }
    
    func test_userList_failure_load() async throws {
        mockRepositoryImplement.errorToThrow = URLError(.badServerResponse)
        await viewModel.LoadUsers()
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertEqual(viewModel.users.count, 0)
    }
}
