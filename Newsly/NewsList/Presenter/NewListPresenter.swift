//
//  NewListPresenter.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import Foundation
import SwiftUI


@MainActor
class NewListPresenter : ObservableObject {
    @Published var articles : [NewsArticle] = []
    @Published var offset = 1
    @Published var isLoading : Bool = false
    
    var categoryName : String {
        return category.rawValue.capitalized
    }
    
    private var interactor : NewsListInteractor
    private var router : HomeRouter
    private var category: Category
    
    init(category: Category) {
        interactor = NewsListInteractor()
        router = HomeRouter()
        self.category = category
        
        Task {
            await loadNewList()
        }
    }
    
    func loadMore() {
        offset += 1
        Task {
            await loadNewList()
        }
    }
    
    private func loadNewList() async  {
        do {
            isLoading = true
            let fetchedArticles = try await interactor.getLiveNews(category: category,limit: 15,offset: offset)
            articles.append(contentsOf: fetchedArticles)
            isLoading = false
        } catch  {
            print(error)
            print(error.localizedDescription)
            isLoading = false
        }
    }
    
    
}

