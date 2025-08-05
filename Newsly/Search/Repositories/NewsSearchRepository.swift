//
//  NewsSearchRepository.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation

class NewsSearchRepository {
    private let apiManager: NewsAPIManager
    
    init() {
        self.apiManager = NewsAPIManager()
    }
}

extension NewsSearchRepository {
    func getLiveNews(search:String,category: Category,limit:Int,offset:Int) async throws -> [NewsArticle] {
        let response = try await apiManager.initRequest(with: SearchRequest.getLiveNews(search: search, category: category,limit: limit,offset: offset), type: NewsResponse.self)
        return response.data
    }
}
