//
//  NewsListView.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import SwiftUI

struct NewsListView: View {
    
    @StateObject var presenter: NewListPresenter
    @Binding var navigationPath: NavigationPath
    var gridItems = [GridItem(.flexible())]
    
    var body: some View {
        
        ZStack {
            ListView(
                articles: presenter.articles,
                itemClicked: { article in
                    navigationPath.append(article)
                },
                loadMore: {
                    presenter.loadMore()
                })
            
            
            if presenter.isLoading {
                LoadingView()
                    .frame(width: 200,height: 200)
            }
        }
        .navigationTitle(presenter.categoryName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NewsListView(presenter: NewListPresenter(category: .general), navigationPath: .constant(NavigationPath()))
}
