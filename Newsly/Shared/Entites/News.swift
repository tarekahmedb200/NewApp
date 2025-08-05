//
//  News.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation

// MARK: - Main Response Structure
struct NewsResponse: Codable {
    let pagination: Pagination
    let data: [NewsArticle]
}

// MARK: - Pagination
struct Pagination: Codable {
    let limit: Int
    let offset: Int
    let count: Int
    let total: Int
}

// MARK: - News Article
struct NewsArticle: Codable , Hashable , Identifiable {
    
    var timeAgo : String {
        publishedAt.timeAgo() ?? "None"
    }
    let id = UUID()
    let author: String?
    let title: String
    let description: String
    let url: String
    let source: String
    let image: String?
    let category: String
    let language: String
    let country: String
    let publishedAt: String
    
    func getImageURL() -> URL? {
        guard let imageURLString = image else { return nil }
        return URL(string: imageURLString)
    }
    
    enum CodingKeys: String, CodingKey {
        case author, title, description, url, source, image, category, language, country
        case publishedAt = "published_at"
    }
}

extension NewsArticle {
    
    /// Creates mock data for testing and development purposes
    static var mockData: [NewsArticle] {
        return [
            NewsArticle(
                author: "John Smith",
                title: "Breaking: Major Tech Company Announces Revolutionary AI Assistant",
                description: "A leading technology company unveiled their latest artificial intelligence assistant that promises to transform how we interact with digital devices.",
                url: "https://example.com/tech-ai-announcement",
                source: "TechNews Daily",
                image: "https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2508/9235482/250w_q95.jpg",
                category: "technology",
                language: "en",
                country: "us",
                publishedAt: "2024-08-03T10:30:00Z"
            ),
            
            NewsArticle(
                author: "Sarah Johnson",
                title: "Climate Summit Reaches Historic Agreement on Carbon Emissions",
                description: "World leaders have agreed to ambitious new targets for reducing carbon emissions in what's being called a landmark environmental deal.",
                url: "https://example.com/climate-summit-agreement",
                source: "Global Environmental Report",
                image: "https://picsum.photos/400/300?random=2",
                category: "environment",
                language: "en",
                country: "global",
                publishedAt: "2024-08-03T08:15:00Z"
            ),
            
            NewsArticle(
                author: nil,
                title: "Stock Markets Show Strong Growth in Q3 Trading",
                description: "Major stock indices posted significant gains this quarter, driven by strong earnings reports from key technology and healthcare sectors.",
                url: "https://example.com/stock-market-growth",
                source: "Financial Times",
                image: nil,
                category: "business",
                language: "en",
                country: "us",
                publishedAt: "2024-08-02T16:45:00Z"
            ),
            
            NewsArticle(
                author: "Dr. Maria Rodriguez",
                title: "New Medical Breakthrough Offers Hope for Cancer Treatment",
                description: "Researchers have developed a novel immunotherapy approach that shows promising results in early clinical trials for multiple cancer types.",
                url: "https://example.com/cancer-treatment-breakthrough",
                source: "Medical Journal Today",
                image: "https://picsum.photos/400/300?random=3",
                category: "health",
                language: "en",
                country: "us",
                publishedAt: "2024-08-02T14:20:00Z"
            ),
            
            NewsArticle(
                author: "Mike Chen",
                title: "Olympic Games Set New Viewership Records Worldwide",
                description: "The latest Olympic Games have broken television and streaming viewership records, with billions of viewers tuning in from around the globe.",
                url: "https://example.com/olympics-viewership-records",
                source: "Sports Network International",
                image: "https://picsum.photos/400/300?random=4",
                category: "sports",
                language: "en",
                country: "global",
                publishedAt: "2024-08-01T12:00:00Z"
            ),
            
            NewsArticle(
                author: "Emma Thompson",
                title: "Space Mission Successfully Lands on Mars, Begins Sample Collection",
                description: "The latest Mars rover mission has successfully touched down and begun collecting soil samples for eventual return to Earth.",
                url: "https://example.com/mars-mission-landing",
                source: "Space Exploration News",
                image: "https://picsum.photos/400/300?random=5",
                category: "science",
                language: "en",
                country: "us",
                publishedAt: "2024-08-01T09:30:00Z"
            ),
            
            NewsArticle(
                author: "Alex Kumar",
                title: "Electric Vehicle Sales Surge 150% in Past Year",
                description: "Electric vehicle adoption continues to accelerate globally, with sales figures showing unprecedented growth across all major markets.",
                url: "https://example.com/ev-sales-surge",
                source: "Automotive Weekly",
                image: "https://picsum.photos/400/300?random=6",
                category: "automotive",
                language: "en",
                country: "global",
                publishedAt: "2024-07-31T18:45:00Z"
            ),
            
            NewsArticle(
                author: nil,
                title: "Local Community Rallies to Support Flood Relief Efforts",
                description: "Citizens and organizations across the region have come together to provide aid and support to families affected by recent flooding.",
                url: "https://example.com/flood-relief-community",
                source: "Local News Network",
                image: "https://picsum.photos/400/300?random=7",
                category: "local",
                language: "en",
                country: "us",
                publishedAt: "2024-07-31T15:10:00Z"
            ),
            
            NewsArticle(
                author: "David Wilson",
                title: "Cryptocurrency Market Shows Signs of Recovery After Recent Volatility",
                description: "Major cryptocurrencies are stabilizing after a period of significant price fluctuations, with analysts pointing to increased institutional adoption.",
                url: "https://example.com/crypto-market-recovery",
                source: "Digital Finance Report",
                image: nil,
                category: "finance",
                language: "en",
                country: "global",
                publishedAt: "2024-07-30T20:30:00Z"
            ),
            
            NewsArticle(
                author: "Lisa Park",
                title: "Renewable Energy Projects Reach New Milestone in Capacity",
                description: "Solar and wind energy installations worldwide have reached a new record for total generating capacity, marking a significant step toward clean energy goals.",
                url: "https://example.com/renewable-energy-milestone",
                source: "Green Energy Today",
                image: "https://picsum.photos/400/300?random=8",
                category: "energy",
                language: "en",
                country: "global",
                publishedAt: "2024-07-30T11:15:00Z"
            )
        ]
    }
    
}
