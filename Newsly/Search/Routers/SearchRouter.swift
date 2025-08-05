//
//  SearchRouter.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation
import SwiftUI

@MainActor
class SearchRouter {
    func makeNewsDetailsView(newsArticle: NewsArticle) -> some View {
        NewsDetailView(newsArticle: newsArticle)
    }
}
