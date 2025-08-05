//
//  HomeView.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation
import SwiftUI
import Lottie


struct HomeView : View {
    
    @StateObject var presenter = HomePresenter()
    @State var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ScrollView {
                
                VStack {
                    
                    if let topNewsArticle = presenter.topNews {
                        MainNewsView(newsArticle: topNewsArticle)
                            .frame(height: 250)
                            .padding()
                            .onTapGesture {
                                navigationPath.append(topNewsArticle)
                            }
                    }else {
                        LottieView(animation: .named(AnimationFileNames.topNewsLoadingAnimation.rawValue))
                            .playing(loopMode: .loop)
                            .frame(height: 250)
                    }
                    
                    CategoriesGridListView { category in
                        navigationPath.append(category)
                    }
                }
                
                
            }
            .background(Color.appBackGround)
            .navigationTitle("Newsly")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: NewsArticle.self) { article in
                presenter.makeNewsDetailView(for: article)
            }
            .navigationDestination(for: Category.self) { category in
                presenter.makeCategoryNewsListView(category: category,navigationPath: $navigationPath)
            }
            
        }
    }
}


#Preview {
    HomeView()
}
