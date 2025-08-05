//
//  SearchInteractor.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation

class SearchInteractor {
    private var repository: NewsSearchRepository
    
    init() {
        self.repository = NewsSearchRepository()
    }
}

extension SearchInteractor {
    func getLiveNews(search:String,category : Category,limit: Int, offset: Int) async throws -> [NewsArticle] {
        return try await repository.getLiveNews(search: search,category: category, limit: limit, offset: offset)
    }
}
