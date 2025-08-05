//
//  NewsListRouter.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation
import SwiftUI

@MainActor
class HomeRouter {
    
    func makeNewsDetailsView(newsArticle: NewsArticle) -> some View {
        NewsDetailView(newsArticle: newsArticle)
    }
    
    func makeCategoryNewsListView(category: Category, navigationPath: Binding<NavigationPath>) -> some View {
        NewsListView(presenter: NewListPresenter(category: category), navigationPath: navigationPath)
    }
}
