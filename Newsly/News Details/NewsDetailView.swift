//
//  NewsDetailView.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation
import SwiftUI
import Kingfisher

struct NewsDetailView: View {
    let newsArticle: NewsArticle

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 20) {
                
                VStack(alignment: .leading, spacing: 16) {
                    Text(newsArticle.title)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)
                    
                    HStack {
                        
                        Text(newsArticle.timeAgo)
                            
                        Spacer()
                        
                        if let author = newsArticle.author, !author.isEmpty {
                            Text("By \(author)")
                        }
                    }
                    .font(.headline)
                    .foregroundStyle(.gray)
                        
                   
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
              
                if let imageURL = newsArticle.getImageURL() {
                    KFImage(imageURL)
                        .placeholder {
                            Rectangle()
                                .foregroundColor(.gray.opacity(0.1))
                                .overlay {
                                    Image(systemName: "photo.fill")
                                        .font(.largeTitle)
                                        .foregroundColor(.gray)
                                }
                        }
                        .resizable()
                        .frame(height: 400)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .padding(.horizontal)
                        .clipped()
                }else {
                    RoundedRectangle(cornerRadius: 20)
                        .foregroundColor(.gray.opacity(0.2))
                        .overlay {
                            VStack(spacing: 8) {
                                Image(systemName: "photo.fill.on.rectangle.fill")
                                    .font(.largeTitle)
                                    .foregroundColor(.gray)
                                Text("No Image")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        .frame(height: 400)
                        .padding(.horizontal)
                        .clipped()
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    
                    Text(newsArticle.source.uppercased())
                        .font(.title2)
                        .fontWeight(.bold)

                    Text(newsArticle.description)
                        .font(.body)
                        .lineSpacing(4)
                    
                    if let url = URL(string: newsArticle.url) {
                        Link("Read Full Article", destination: url)
                            .font(.headline)
                            .padding(.top, 10)
                            .tint(.blue)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .padding(.vertical)
        .background(Color.appBackGround)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct NewsDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            NewsDetailView(newsArticle: NewsArticle.mockData[0])
        }
    }
}
