//
//  RecipeDetailScreen.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct RecipeDetailScreen: View {
    @State var recipe: Recipe
    @Environment(\.dismiss) var dismiss // For the Back button
    
    var body: some View {
        VStack{
            DetailViewHeader(dismissAction: dismiss.callAsFunction)
            ScrollView {
                
                VStack(alignment: .leading, spacing: 0) {
                    // MARK: - 1. Image and Header
                    RecipeImageHeader(imageURL: recipe.image)
                }
                
                // MARK: - 2. Title, Meta, and Tags
                VStack(alignment: .leading, spacing: 0){
                    TitleAndMetadataView(recipe: recipe)}
                
                VStack(alignment: .leading, spacing: 0) {
                    
                    // MARK: - 3. Nutrition Section
                    NutritionView()
                }
                VStack(alignment: .leading, spacing: 0) {
                    // MARK: - 4. Ingredients
                    SectionHeader(title: "Ingredients")
                    IngredientsListView(ingredients: recipe.ingredients)
                    
                    // MARK: - 5. Instructions
                    SectionHeader(title: "Instructions")
                    InstructionsListView(instructions: recipe.instructions)
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
            }}
        .edgesIgnoringSafeArea(.top)
        .navigationBarHidden(true)
    }
}

#Preview {
    //    RecipeDetailScreen()
}

struct DetailViewHeader: View {
    let dismissAction: () -> Void
    var body: some View {
        // Custom Navigation Bar
        HStack {
            Button {
                dismissAction()
            } label: {
                Image(systemName: "chevron.left")
                    .padding(10)
                    .background(.ultraThinMaterial)
                    .clipShape(Circle())
            }
            
            Spacer()
            
            Button {
                //                viewModel.mapPinTapped()
                print("tapped")
            } label: {
                //                Image(systemName: "mappin.circle.fill")
                //                    .padding(10)
                //                    .background(.ultraThinMaterial)
                //                    .clipShape(Circle())
            }
        }
        .padding(.horizontal)
        .padding(.top, 50) // Adjust for status bar
    }
}

// MARK: - Utility/Small Reusable Views

struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.title2)
            .fontWeight(.semibold)
            .padding(.vertical, 5)
    }
}

struct InfoBadge: View {
    let icon: String
    let text: String
    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: icon)
            Text(text)
        }
    }
}

struct TagsFlowView: View {
    let tags: [String]
    
    var body: some View {
        HStack {
            ForEach(tags, id: \.self) { tag in
                Text(tag)
                    .font(.caption)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.green.opacity(0.2))
                    .foregroundColor(.green.opacity(0.8))
                    .cornerRadius(8)
            }
        }
    }
}
