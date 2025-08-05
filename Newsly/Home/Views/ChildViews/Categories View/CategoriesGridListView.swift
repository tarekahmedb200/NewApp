//
//  CategoriesGridListView.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import SwiftUI

struct CategoriesGridListView: View {
    
    let gridItems: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
    var itemClicked: ((Category) -> Void)
    
    var body: some View {
        ScrollView {
            
            Section {
                LazyVGrid(columns: gridItems,spacing: 10) {
                    ForEach(Category.allCases,id: \.self) { category in
                        CategoryItemView(category: category)
                            .frame(width: UIScreen.main.bounds.width / 2 - 40)
                            .padding()
                            .onTapGesture {
                                itemClicked(category)
                            }
                    }
                }
            } header: {
                
                HStack {
                    Text("Explore Categories")
                        .padding()
                        .font(.title)
                        .foregroundStyle(.black)
                        .bold()
                    
                    Spacer()
                }
               
                
            }
            
        }
    }
}

#Preview {
    CategoriesGridListView(itemClicked: { _ in })
}
