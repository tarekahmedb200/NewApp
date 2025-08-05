//
//  NewsListRepository.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation


class NewsListRepository {
    private let apiManager: NewsAPIManager
    
    init() {
        self.apiManager = NewsAPIManager()
    }
}

extension NewsListRepository {
    func getLiveNews(category: Category,limit:Int,offset:Int) async throws -> [NewsArticle] {
        let response = try await apiManager.initRequest(with: NewListRequest.getLiveNews(category: category,limit: limit,offset: offset), type: NewsResponse.self)
        return response.data
    }
}
