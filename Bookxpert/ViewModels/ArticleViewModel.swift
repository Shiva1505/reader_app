//
//  ArticleViewModel.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import Foundation

class ArticleViewModel {
    // MARK: - Properties
    
    private let networkService = NetworkService.shared
    private let storageService = StorageService.shared
    
    private(set) var articles: [Article] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String? = nil
    
    var onArticlesUpdated: (() -> Void)?
    var onErrorOccurred: ((String) -> Void)?
    var onLoadingStatusChanged: ((Bool) -> Void)?
    
    // MARK: - Public Methods
    
    func fetchArticles(forceRefresh: Bool = false) {
        // If we're not forcing a refresh and we have cached articles, load from cache
        if !forceRefresh {
            let cachedArticles = storageService.fetchAllArticles()
            if !cachedArticles.isEmpty {
                self.articles = cachedArticles
                self.onArticlesUpdated?()
                return
            }
        }
        
        // Otherwise fetch from network
        setLoading(true)
        
        networkService.fetchTopHeadlines { [weak self] result in
            guard let self = self else { return }
            
            self.setLoading(false)
            
            switch result {
            case .success(let response):
                self.articles = response.articles
                self.storageService.saveArticles(response.articles)
                self.onArticlesUpdated?()
                
            case .failure(let error):
                self.handleError(error)
                
                // If we have cached articles, use them as fallback
                let cachedArticles = self.storageService.fetchAllArticles()
                if !cachedArticles.isEmpty {
                    self.articles = cachedArticles
                    self.onArticlesUpdated?()
                }
            }
        }
    }
    
    func searchArticles(query: String) {
        if query.isEmpty {
            // If query is empty, restore all articles
            let cachedArticles = storageService.fetchAllArticles()
            self.articles = cachedArticles
            self.onArticlesUpdated?()
            return
        }
        
        // First try to search locally
        let localResults = storageService.searchArticles(with: query)
        if !localResults.isEmpty {
            self.articles = localResults
            self.onArticlesUpdated?()
            return
        }
        
        // If no local results, try to search online
        setLoading(true)
        
        networkService.searchArticles(query: query) { [weak self] result in
            guard let self = self else { return }
            
            self.setLoading(false)
            
            switch result {
            case .success(let response):
                self.articles = response.articles
                // We don't save search results to cache
                self.onArticlesUpdated?()
                
            case .failure(let error):
                self.handleError(error)
            }
        }
    }
    
    // MARK: - Private Methods
    
    private func setLoading(_ loading: Bool) {
        isLoading = loading
        onLoadingStatusChanged?(loading)
    }
    
    private func handleError(_ error: NetworkError) {
        errorMessage = error.message
        onErrorOccurred?(error.message)
    }
}
