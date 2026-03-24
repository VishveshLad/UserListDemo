//
//  AppCoordinator.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

final class AppCoordinator {
    let apiClient: APIClientProtocol
    
    // repository implemented
    lazy var userRepositoryImplement: UserRepository = {
        return UserRepositoryImplement(apiClient: apiClient)
    }()
    
    // useCase
    lazy var userListUseCase: FetchUsersUseCase = {
        return FetchUsersUseCase(userRepository: userRepositoryImplement)
    }()
    
    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }
}
