//
//  User.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - Domain Entity
struct User: Identifiable {
    let id: Int
    let name: String
    let email: String
}
