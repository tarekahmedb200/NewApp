//
//  NewListPresenter.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation
import SwiftUI

@MainActor
class HomePresenter : ObservableObject {
    @Published var topNews: NewsArticle?
    @Published var isLoading: Bool = false
    private var interactor : NewsListInteractor
    private var router : HomeRouter
    
    init() {
        interactor = NewsListInteractor()
        router = HomeRouter()
        
        Task {
            await loadtopNewArticle()
        }
    }
    
    func loadtopNewArticle() async  {
        do {
            isLoading = true
            let newsList = try await interactor.getLiveNews(category: .general,limit: 1,offset: 1)
            topNews = newsList.first
            isLoading = false
        } catch  {
            print(error)
            print(error.localizedDescription)
            isLoading = false
        }
    }
    
    func makeNewsDetailView(for newsArticle: NewsArticle) -> some View {
        router.makeNewsDetailsView(newsArticle: newsArticle)
    }
    
    func  makeCategoryNewsListView(category: Category, navigationPath: Binding<NavigationPath>) -> some View {
        router.makeCategoryNewsListView(category: category, navigationPath: navigationPath)
    }
    
}
