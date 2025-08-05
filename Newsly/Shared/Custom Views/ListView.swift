//
//  ListView.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import SwiftUI

struct ListView: View {
    
    var articles : [NewsArticle]
    var gridItems = [GridItem(.flexible())]
    var itemClicked : (NewsArticle) -> Void
    var loadMore : () -> Void
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: gridItems, spacing: 10) {
                ForEach(articles) { article in
                    NewsItemView(article: article)
                        .padding()
                        .onTapGesture {
                            itemClicked(article)
                        }
                        .onAppear {
                            if articles.last == article {
                                loadMore()
                            }
                        }
                }
            }
        }
    }
}

#Preview {
    ListView(
        articles: NewsArticle.mockData,
        itemClicked: { _ in},
        loadMore : { })
}
