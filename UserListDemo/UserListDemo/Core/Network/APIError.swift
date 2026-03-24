//
//  APIError.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - APIError
enum APIError: Error {
    case invalidURL
    case decodingError
    case httpError(Int)
    case invalidResponse
    case networkError(Error)
}
