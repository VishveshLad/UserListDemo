//
//  UserListView.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import SwiftUI

struct UserListView: View {
    @StateObject var viewModel: UserListViewModel
    
    init(viewModel: UserListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack{
            Group {
                if viewModel.isLoading {
                    ProgressView()
                }else if let error = viewModel.errorMessage{
                    Text(error)
                }else {
                    List(viewModel.users) { user in
                        VStack(alignment: .leading){
                            Text(user.name).font(.headline)
                            Text(user.email).font(.subheadline)
                        }
                    }
                }
            }
            .navigationTitle("Users")
        }.onAppear {
            Task{
                await viewModel.LoadUsers()
            }
        }
    }
}

//#Preview {
//    UserListView()
//}
