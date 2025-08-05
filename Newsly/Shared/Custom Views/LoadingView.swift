//
//  LoadingView.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import SwiftUI
import Lottie

struct LoadingView: View {
    var body: some View {
        
        ZStack {
            
            Color.blue.opacity(0.4)
            
            LottieView(animation: .named(AnimationFileNames.loadingAnimation.rawValue))
                .playing(loopMode: .loop)
                .padding()
        }
        .clipShape(Circle())
      
    }
}

#Preview {
    LoadingView()
}
