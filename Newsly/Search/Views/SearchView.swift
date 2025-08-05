//
//  SearchView.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import SwiftUI

struct SearchView: View {
    
    @StateObject var presenter = SearchPresenter()
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            
            ZStack {
                VStack {
                    
                    // Horizontal Category Selector
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(Category.allCases,id:\.self) { category in
                                Text(category.rawValue)
                                    .font(.headline)
                                    .foregroundColor(presenter.selectedCategory == category ? .white : .black)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(presenter.selectedCategory == category ? Color.blue : Color.gray.opacity(0.2))
                                    .clipShape(Capsule())
                                    .onTapGesture {
                                        presenter.selectedCategory = category
                                    }
                            }
                            
                        }
                        .padding()
                    }
                    
                    // List of Articles
                    ListView(
                        articles: presenter.articles,
                        itemClicked: { article in
                            navigationPath.append(article)
                        },
                        loadMore: {
                            presenter.loadMore()
                        })
                }
                .background(Color.appBackGround)
                
                if presenter.isLoading {
                    LoadingView()
                        .frame(width: 200,height: 200)
                }
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $presenter.search, prompt: "Search News...")
        }
    }
}

#Preview {
    SearchView()
}
