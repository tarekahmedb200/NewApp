//
//  CategoryItemView.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import SwiftUI

struct CategoryItemView: View {
    
    var category: Category
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            
            Image(systemName: category.systemIcon)
                .padding()
                .background(Color.white.opacity(0.2))
                .clipShape(Circle())
            
            Text(category.rawValue.capitalized)
                .font(.subheadline)
                .bold()
        }
        .frame(maxWidth: .infinity)
        .foregroundColor(.white)
        .padding(.vertical,20)
        .padding(.horizontal,30)
        .background(category.gradientColors)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
    
}

#Preview {
    CategoryItemView(category: Category.business)
}
