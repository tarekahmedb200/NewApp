//
//  NewListRouter.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import Foundation
import SwiftUI

class NewListRouter {
    
    func makeNewsDetailsView(newsArticle: NewsArticle) -> some View {
        NewsDetailView(newsArticle: newsArticle)
    }
    
}
