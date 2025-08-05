//
//  NewsItemView.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import SwiftUI
import Kingfisher

struct NewsItemView: View {
    
    var article: NewsArticle
    
    var body: some View {
        
        VStack(alignment: .leading,spacing: 20) {
            
            HStack(alignment: .top,spacing: 10) {
                
                Group {
                    if let imageURL = article.getImageURL() {
                        KFImage(imageURL)
                            .placeholder {
                                Rectangle()
                                    .foregroundColor(.gray.opacity(0.3))
                                    .overlay {
                                        Image(systemName: "photo")
                                            .foregroundColor(.gray)
                                    }
                            }
                            .resizable()
                        
                    }else {
                        Rectangle()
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
                    }
                }
                .frame(width: 100, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                
                
                VStack(alignment: .leading) {
                    
                    Text(article.source)
                        .lineLimit(2)
                        .font(.subheadline)
                        .padding(.vertical,5)
                        .padding(.horizontal,10)
                        .background(.gray.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    Text(article.title)
                        .lineLimit(3)
                        .truncationMode(.tail)
                        .font(.headline)
                        .bold()
                        .foregroundStyle(.black)
                }
                
            }
            
            HStack(spacing: 15) {
                
                Label {
                    Text(article.author ?? "Auth unknown")
                        .lineLimit(2)
                } icon: {
                    Image(systemName: "newspaper")
                }
                
                Label {
                    Text(article.timeAgo)
                        .lineLimit(2)
                } icon: {
                    Image(systemName: "clock")
                }
                
                Spacer()
                
            }
            .foregroundStyle(.gray)
            
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
       
    }
}

#Preview {
    NewsItemView(article: NewsArticle.mockData[0])
        .background(.white)
}
