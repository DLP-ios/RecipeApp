//
//  FavoritesView.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI
import CoreData
/*struct FavoritesView: View {
//    @Environment(\.managedObjectContext) private var viewContext
//    @FetchRequest(
//        sortDescriptors: [NSSortDescriptor(keyPath: \RecipeEntity.id, ascending: true)],
//        animation: .default)
//    private var items: FetchedResults<RecipeEntity>
//    @StateObject var viewModel = RecipeViewModel()
    
    var favoriteRecipes: [Recipe] = []
    private let dataManager = BookmarkDataManager.shared
    
    init() {
        favoriteRecipes = dataManager.fetchAllRecipes() as! [Recipe]
    }
    
    var body: some View {
        // Recipe List
        List {
//            ForEach(items.indices, id: \.self) { index in
//                let items = items[index]
//                NavigationLink {
//                    
//                    RecipeDetailScreen(viewModel: viewModel, index: index)
//                } label: {
//                    
//                    RecipesInfoCell(recipe: items)
//                        .listRowSeparator(.hidden)
//                        .listRowBackground(Color.clear)
//                        .padding(.vertical, 4)
//
//                }
//                
//                
//            }
        }
        .listStyle(.plain)
        .background(Color(.systemGroupedBackground))

    }
}*/


struct FavoritesScreen: View {
    @ObservedObject var viewModel: RecipeViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            
            
            if viewModel.favoriteRecipes.isEmpty {
                Text("No favorites yet")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                // Header
                HStack {
                    Text("Favorites")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
    //                Toggle(isOn: .constant(false)) {
    //                    Text("")
    //                }
    //                .labelsHidden()
    //                .toggleStyle(SwitchToggleStyle(tint: .accentColor))
                }
                .padding([.horizontal, .top])
                .padding(.bottom, 8)
                List {
                    ForEach(viewModel.favoriteRecipes) { recipe in
                        NavigationLink {
                            RecipeDetailScreen(recipe: recipe)
                        } label: {
//                            RecipesInfoCell(recipe: $recipe)  // this line for update actual data
                            RecipesInfoCell(recipe: recipe, onBookmarkTapped: {
                                viewModel.toggleFavorite(for: recipe)
                            })
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                                .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain) // ✅ allows inner buttons to work independently
                        
                        
                        
//                        RecipesInfoCell(recipe: recipe) {
//                            viewModel.toggleFavorite(for: recipe)   // remove bookmark
//                        }
//                        .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
            }
        }
//        .navigationTitle("Favorites")
        .navigationBarHidden(true)
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}


#Preview {
//    FavoritesView()
    FavoritesScreen(viewModel: RecipeViewModel.init())
}
