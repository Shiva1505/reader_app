//
//  OfflineTestHelper.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import Foundation

/// Helper class to test offline functionality
class OfflineTestHelper {
    
    static let shared = OfflineTestHelper()
    
    private init() {}
    
    /// Simulates offline mode by intercepting network requests
    func enableOfflineMode() {
        // Create a URLProtocol subclass that will intercept all network requests
        URLProtocol.registerClass(OfflineURLProtocol.self)
    }
    
    /// Disables offline mode simulation
    func disableOfflineMode() {
        URLProtocol.unregisterClass(OfflineURLProtocol.self)
    }
    
    /// Clears the article cache to test fresh offline state
    func clearArticleCache() {
        StorageService.shared.deleteAllArticles()
    }
    
    /// Adds some sample articles to the cache for testing
    func populateSampleArticles() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        
        let sampleArticles = [
            Article(
                id: "sample-1",
                title: "Sample Article 1 for Offline Testing",
                description: "This is a sample article for testing offline functionality",
                content: "This is the full content of sample article 1 for testing offline functionality.",
                author: "Test Author 1",
                publishedAt: dateFormatter.string(from: Date()),
                url: "https://example.com/article1",
                urlToImage: nil
            ),
            Article(
                id: "sample-2",
                title: "Sample Article 2 for Offline Testing",
                description: "This is another sample article for testing offline functionality",
                content: "This is the full content of sample article 2 for testing offline functionality.",
                author: "Test Author 2",
                publishedAt: dateFormatter.string(from: Date().addingTimeInterval(-86400)), // 1 day ago
                url: "https://example.com/article2",
                urlToImage: nil
            )
        ]
        
        StorageService.shared.saveArticles(sampleArticles)
    }
}

/// Custom URLProtocol that simulates network failure for all requests
class OfflineURLProtocol: URLProtocol {
    
    override class func canInit(with request: URLRequest) -> Bool {
        // Handle all requests
        return true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        return request
    }
    
    override func startLoading() {
        // Simulate network error
        let error = NSError(domain: NSURLErrorDomain, code: NSURLErrorNotConnectedToInternet, userInfo: nil)
        client?.urlProtocol(self, didFailWithError: error)
    }
    
    override func stopLoading() {
        // Nothing to do here
    }
}
