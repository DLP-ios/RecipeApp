//
//  TitleAndMetadataView.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

//struct TitleAndMetadataView1: View {
//    @State var viewModel: Recipe
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 10) {
//            Text(viewModel.name)
//                .font(.largeTitle)
//                .fontWeight(.bold)
//            
//            // Time, Servings, Difficulty
//            HStack(spacing: 8) {
//                InfoBadge(icon: "timer", text: "\(viewModel.prepTimeMinutes)")
//                InfoBadge(icon: "fork.knife", text: "\(viewModel.servings)")
//                InfoBadge(icon: "figure.walk", text: viewModel.difficulty.rawValue)
//            }
//            .font(.subheadline)
//            .foregroundColor(.secondary)
//            
//            // Rating and Reviews
//            HStack(spacing: 4) {
//                Image(systemName: "star.fill")
//                    .foregroundColor(.orange)
//                Text("\(viewModel.rating)")
//            }
//            .font(.callout)
//            
//            // Tags
//            TagsFlowView(tags: viewModel.tags)
//        }
//    }
//}

//#Preview {
//    TitleAndMetadataView()
//}


struct TitleAndMetadataView: View {
    // Change @State var viewModel: Recipe to a constant
    let recipe: Recipe
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(recipe.name) // Use 'recipe'
                .font(.largeTitle)
                .fontWeight(.bold)
            
            // Time, Servings, Difficulty
            HStack(spacing: 8) {
                InfoBadge(icon: "timer", text: "\(recipe.prepTimeMinutes)") // Use 'recipe'
                InfoBadge(icon: "fork.knife", text: "\(recipe.servings)") // Use 'recipe'
                InfoBadge(icon: "figure.walk", text: recipe.difficulty.rawValue) // Use 'recipe'
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
            
            // Rating and Reviews
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.orange)
                Text("\(recipe.rating)") // Use 'recipe'
            }
            .font(.callout)
            
            // Tags
            TagsFlowView(tags: recipe.tags) // Use 'recipe'
        }
        .padding(.horizontal) // Added padding for better layout
    }
}
