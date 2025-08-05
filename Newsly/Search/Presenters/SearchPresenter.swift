//
//  SearchPresenter.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class SearchPresenter : ObservableObject {
    @Published var articles: [NewsArticle] = []
    @Published var search : String = ""
    @Published var selectedCategory : Category = .general
    @Published var offset: Int = 1
    @Published var isLoading: Bool = false
    
    private var interactor : SearchInteractor
    private var router : SearchRouter
    
    private var currentSearch : String = ""
    private var currentCategory: Category = .general
    
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        interactor = SearchInteractor()
        router = SearchRouter()
        
        Task {
            await loadtopNewArticle()
        }
        
        observeSearchText()
        observeCategory()
    }
    
    func loadMore() {
        offset += 1
        
        Task {
            await loadtopNewArticle()
        }
    }
    
    func makeNewsDetailView(for newsArticle: NewsArticle) -> some View {
        router.makeNewsDetailsView(newsArticle: newsArticle)
    }
    
    private func observeSearchText() {
        $search
            .throttle(for: 0.5, scheduler: DispatchQueue.main, latest: true)
            .sink { [weak self] _ in
                self?.searchNews()
            }
            .store(in: &cancellables)
        
    }
    
    private func observeCategory() {
        $selectedCategory
            .throttle(for: 0.5, scheduler: DispatchQueue.main, latest: true)
            .sink { [weak self] _ in
                self?.searchNews()
            }
            .store(in: &cancellables)
    }
    
    private func searchNews() {
        guard isSearchChanged() else {
            return
        }
        
        resetSearch()
        
        Task {
            await loadtopNewArticle()
        }
    }
    
    private func isSearchChanged() -> Bool {
        return search != currentSearch || selectedCategory != currentCategory
    }
    
    private func resetSearch() {
        offset = 1
        articles.removeAll()
        currentSearch = search
        currentCategory = selectedCategory
    }
    
    private func loadtopNewArticle() async  {
        do {
            isLoading = true
            let fetchedArticles = try await interactor.getLiveNews(search:currentSearch,category: currentCategory,limit: 20,offset: offset)
            articles.append(contentsOf: fetchedArticles)
            isLoading = false
        } catch  {
            print(error)
            print(error.localizedDescription)
            isLoading = false
        }
    }
    
}
