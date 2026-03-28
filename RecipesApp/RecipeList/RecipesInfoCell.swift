//
//  RecipesInfoCell.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI


// MARK: - 2. RecipeInfoCell (with fixes)
struct RecipesInfoCell: View {
    //    @Binding var recipe: Recipe // this line for update actual data
    let recipe: Recipe
    var onBookmarkTapped: () -> Void
    
    var body: some View {
        HStack(alignment: .center, spacing: 15) {
            VStack(alignment: .center) {
                RecipeImage(recipe: recipe)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)
                    .fontWeight(.medium)
                
                RatingView
                TimeAndServingView // Extracted to a computed property
                TagsAndDifficultyView // Extracted to a computed property
            }
            
            Spacer()
            
            BookmarkView // Extracted to a computed property
        }
        .padding(.vertical, 5)
        .padding(.horizontal, 10)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
    }
    
    // MARK: - Computed Properties (The Fix)
    
    private var RatingView: some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
                .font(.caption)
                .foregroundColor(.orange)
            Text(String(format: "%.1f", recipe.rating))
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    private var TimeAndServingView: some View {
        HStack {
            Image(systemName: "timer") // Changed from hourglass for consistency
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Display Total Time
            Text("\(recipe.prepTimeMinutes)")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Display Servings (assuming cookTimeMinutes was meant to be servings)
            Image(systemName: "person.2.fill")
                .font(.caption)
                .foregroundColor(.secondary)
            Text("\(recipe.servings) servings")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    private var TagsAndDifficultyView: some View {
        HStack(spacing: 5) {
            // Replaced the broken tag logic with a simple ForEach
            //            ForEach(recipe.difficulty, id: \.self) { tag in
            //                Text(tag.rawValue)
            //                    .font(.caption2)
            //                    .padding(.horizontal, 8)
            //                    .padding(.vertical, 4)
            //                    .background(tag == . ? Color.green.opacity(0.8) : Color.blue.opacity(0.6))
            //                    .foregroundColor(.white)
            //                    .cornerRadius(8)
            //            }
            
            // Difficulty Badge
            Text(recipe.difficulty.rawValue)
                .font(.caption2)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(recipe.difficulty.color)
                .foregroundColor(.white)
                .cornerRadius(8)
        }
    }
    
    private var BookmarkView: some View {
        /* Group {
         if let fav = recipe.isFav, fav == true {
         Image(systemName: "bookmark.fill")
         .font(.title2)
         .foregroundColor(.accentColor)
         .onTapGesture {
         print("Favotite Tapped")
         //                        onFavChange(false)
         }
         } else {
         Image(systemName: "bookmark")
         .font(.title2)
         .foregroundColor(.gray.opacity(0.5))
         .onTapGesture {
         print("Favotite Tapped")
         //                        onFavChange(true)
         }
         }
         }*/
        Button {
//            recipe.isFav!.toggle() // directly modifies the element // this line for update actual data
            onBookmarkTapped()
            print("isFavorite")
        } label: {
            Image(systemName: recipe.isFav! ? "bookmark.fill" : "bookmark")
                .foregroundColor(recipe.isFav! ? .red : .gray)
        }
        .buttonStyle(.plain) // important!
        
        
    }
    
}


// MARK: - 3. Helper View for Image (Optional, but good practice)
struct RecipeImage: View {
    let recipe: Recipe
    var body: some View {
        
        
        AsyncImage(url: URL(string: recipe.image)) { image in
            image
                .image?.resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
                .clipShape(Rectangle())
        }
        
    }
}

