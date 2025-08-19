//
//  NetworkService.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case unknown
    
    var message: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Error decoding data"
        case .serverError(let code):
            return "Server error: \(code)"
        case .unknown:
            return "Unknown error occurred"
        }
    }
}

class NetworkService {
    // Singleton instance
    static let shared = NetworkService()
    
    // You would normally use your own API key here
    // For demo purposes, we're using a placeholder
    private let apiKey = "265a0d3518874c76ae7ebc86408b11d2"
    private let baseURL = "https://newsapi.org/v2"
    
    private init() {}
    
    // Fetch top headlines
    func fetchTopHeadlines(page: Int = 1, pageSize: Int = 20, completion: @escaping (Result<ArticleResponse, NetworkError>) -> Void) {
        let endpoint = "/top-headlines"
        let queryItems = [
            URLQueryItem(name: "country", value: "us"),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "pageSize", value: String(pageSize)),
            URLQueryItem(name: "apiKey", value: apiKey)
        ]
        
        performRequest(endpoint: endpoint, queryItems: queryItems, completion: completion)
    }
    
    // Search articles
    func searchArticles(query: String, page: Int = 1, pageSize: Int = 20, completion: @escaping (Result<ArticleResponse, NetworkError>) -> Void) {
        let endpoint = "/everything"
        let queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "pageSize", value: String(pageSize)),
            URLQueryItem(name: "apiKey", value: apiKey)
        ]
        
        performRequest(endpoint: endpoint, queryItems: queryItems, completion: completion)
    }
    
    // Generic request method
    private func performRequest<T: Decodable>(endpoint: String, queryItems: [URLQueryItem], completion: @escaping (Result<T, NetworkError>) -> Void) {
        guard var urlComponents = URLComponents(string: baseURL + endpoint) else {
            completion(.failure(.invalidURL))
            return
        }
        
        urlComponents.queryItems = queryItems
        
        guard let url = urlComponents.url else {
            completion(.failure(.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let _ = error {
                completion(.failure(.unknown))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.unknown))
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.serverError(httpResponse.statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            
            do {
                let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                print("Decoding error: \(error)")
                completion(.failure(.decodingError))
            }
        }
        
        task.resume()
    }
}
