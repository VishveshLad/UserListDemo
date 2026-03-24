//
//  UserListDemoApp.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import SwiftUI

@main
struct UserListDemoApp: App {
    private var appCoordinator: AppCoordinator
    init() {
        self.appCoordinator = AppCoordinator()
    }
    var body: some Scene {
        WindowGroup {
            UserListView(viewModel: UserListViewModel(useCase: appCoordinator.userListUseCase))
        }
    }
}
