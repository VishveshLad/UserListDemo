//
//  APIClient.swift
//  UserListDemo
//
//  Created by Vishvesh Lad on 24/03/26.
//

import Foundation

// MARK: - APIClient
protocol APIClientProtocol {
    func request<T: Decodable>(url: URL) async throws -> T
}

final class APIClient: APIClientProtocol {
    private var session: URLSession
    private var decoder: JSONDecoder
    
    init(session: URLSession = URLSession.shared) {
        self.session = session
        self.decoder = JSONDecoder()
    }
    func request<T: Decodable>(url: URL) async throws -> T {
        var request = URLRequest(url: url)
        request.timeoutInterval = 10.0
        
        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard httpResponse.statusCode == 200 else {
            throw APIError.httpError(httpResponse.statusCode)
        }
    
        do {
            return try decoder.decode(T.self, from: data)
        }catch{
            throw APIError.decodingError
        }
    }
}
