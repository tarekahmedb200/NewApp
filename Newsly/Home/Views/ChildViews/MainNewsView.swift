//
//  MainNewsView.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import SwiftUI
import Kingfisher
import Lottie

struct MainNewsView: View {
    
    var newsArticle: NewsArticle
    
    var body: some View {
        ZStack {
            
            if let imageURL = newsArticle.getImageURL() {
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
            
            VStack(alignment: .leading,spacing: 15) {
                
                Spacer()
                
                VStack(alignment: .leading,spacing: 15) {
                    
                    LottieView(animation: .named(AnimationFileNames.liveAnimation.rawValue))
                        .playing(loopMode: .loop)
                        .frame(width: 50, height: 20)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    
                    Text(newsArticle.title)
                        .font(.title3)
                    
                    HStack(spacing: 15) {
                        
                        Label {
                            Text(newsArticle.source)
                        } icon: {
                            Image(systemName: "newspaper")
                        }
                        
                        Label {
                            Text(newsArticle.timeAgo)
                        } icon: {
                            Image(systemName: "clock")
                        }
                        
                        Spacer()
                    }
                    
                }
                .padding(.leading,10)
                .padding(.bottom,10)
                .bold()
                .foregroundStyle(.white)
                
            }
            .frame(maxWidth: .infinity)
            .frame(maxHeight: .infinity)
            .background(LinearGradient(colors: [.black.opacity(0.2), .black.opacity(0.5)], startPoint: .top, endPoint: .bottom))
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    
    @ViewBuilder
    func iconText(iconName: String, text: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: iconName)
            Text(text)
        }
        .padding()
    }
}

#Preview {
    MainNewsView(newsArticle: NewsArticle.mockData[0])
        .frame(height: 250)
        .padding()
}
