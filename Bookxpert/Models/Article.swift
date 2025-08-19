//
//  Article.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import Foundation

struct Article: Codable, Identifiable {
    let id: String
    let title: String
    let description: String?
    let content: String?
    let author: String?
    let publishedAt: String
    let url: String
    let urlToImage: String?
    let source: Source?
    
    // Computed property to convert publishedAt string to Date
    var publishedDate: Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        return dateFormatter.date(from: publishedAt)
    }
    
    // Formatted date string for display
    var formattedDate: String {
        guard let date = publishedDate else { return "Unknown date" }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .medium
        return displayFormatter.string(from: date)
    }
    
    // Source structure from the API
    struct Source: Codable {
        let id: String?
        let name: String?
    }
    
    // Custom CodingKeys to handle missing fields
    enum CodingKeys: String, CodingKey {
        case title, description, content, author, publishedAt, url, urlToImage, source
    }
    
    // Custom initializer to handle missing id
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        title = try container.decode(String.self, forKey: .title)
        description = try container.decodeIfPresent(String.self, forKey: .description)
        content = try container.decodeIfPresent(String.self, forKey: .content)
        author = try container.decodeIfPresent(String.self, forKey: .author)
        publishedAt = try container.decode(String.self, forKey: .publishedAt)
        url = try container.decode(String.self, forKey: .url)
        urlToImage = try container.decodeIfPresent(String.self, forKey: .urlToImage)
        source = try container.decodeIfPresent(Source.self, forKey: .source)
        
        // Generate an ID from the URL if none is provided
        id = url.hashValue.description
    }
    
    // Custom initializer for creating articles manually
    init(id: String, title: String, description: String?, content: String?, author: String?, publishedAt: String, url: String, urlToImage: String?, source: Source? = nil) {
        self.id = id
        self.title = title
        self.description = description
        self.content = content
        self.author = author
        self.publishedAt = publishedAt
        self.url = url
        self.urlToImage = urlToImage
        self.source = source
    }
}

// Response structure for the articles API
struct ArticleResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}
