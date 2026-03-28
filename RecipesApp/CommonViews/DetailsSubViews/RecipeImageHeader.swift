//
//  RecipeImageHeader.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct RecipeImageHeader: View {
    let imageURL: String
    
    var body: some View {
        ZStack(alignment: .center) {
            // Placeholder for Image loading (e.g., AsyncImage or Kingfisher)
            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .image?.resizable()
                    .scaledToFill()
                    .frame(height: 300)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .clipShape(Rectangle())
            }
        }
    }
}

//#Preview {
//    RecipeImageHeader()
//}
