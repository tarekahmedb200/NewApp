//
//  NewsListInteractor.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation

class NewsListInteractor {
    private var repository: NewsListRepository
    
    init() {
        self.repository = NewsListRepository()
    }
}

extension NewsListInteractor {
    func getLiveNews(category : Category,limit: Int, offset: Int) async throws -> [NewsArticle] {
        return try await repository.getLiveNews(category: category, limit: limit, offset: offset)
    }
}
