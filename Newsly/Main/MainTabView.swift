//
//  TabView.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation
import SwiftUI


struct MainTabView: View {
    var body: some View {
        TabView {
            // Home Tab
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            // Search Tab
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(1)
        }
    }
}

#Preview {
    MainTabView()
}
