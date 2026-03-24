//
//  UserListViewModel.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Combine
import Foundation


final class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let useCase: FetchUsersUseCase
    
    init(useCase: FetchUsersUseCase){
        self.useCase = useCase
    }
    
    func LoadUsers() async {
        isLoading = true
        defer { isLoading = false }
        do {
            users = try await useCase.execute()
        }catch(let error) {
            errorMessage = error.localizedDescription.description
        }
    }
}
