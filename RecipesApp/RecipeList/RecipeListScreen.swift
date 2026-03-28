//
//  RecipeListScreen.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 10/10/25.
//

import SwiftUI



struct RecipeListScreen: View {
    
    @StateObject var viewModel: RecipeViewModel = RecipeViewModel()
    
//    var filteredRecipes: [Recipe] {
//        viewModel.recipeList.filter { recipe in
//            (viewModel.searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(viewModel.searchText)) &&
//            (viewModel.selectedFilter == nil || recipe.cuisine.contains(viewModel.selectedFilter!.rawValue))
//        }
//    }
    
    @State private var selectedTab: TabSelection = .recipes
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                
                // 2. Conditional View Display based on selectedTab
                Group {
                    if selectedTab == .recipes {
                        RecipeTabView(
                            viewModel: viewModel, searchText: $viewModel.searchText,
                            selectedFilter: $viewModel.selectedFilter,
//                            filteredRecipes: filteredRecipes
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity) //1.for fixing the size of the entire screen upto tab bar 2.for top moving the tabbar to middle of the screen
                    } else if selectedTab == .favorites {
//                        Text("Favorites Screen")
//                            .font(.largeTitle)
//                            .frame(maxWidth: .infinity, maxHeight: .infinity)
//                            .background(Color(.systemGroupedBackground))
                        FavoritesScreen(viewModel: viewModel)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else if selectedTab == .shopping {
                        Text("Shopping List Screen")
                            .font(.largeTitle)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.systemGroupedBackground))
                    }
                }
                .listStyle(.plain) // Apply list style to the content area
                
                // 3. Pass Binding to Tab Bar
                CustomTabBar(selectedTab: $selectedTab)
            }
            .navigationBarHidden(true)
            .ignoresSafeArea(.keyboard, edges: .bottom)
        }.onAppear {
//            viewModel.fetchRecipeList()
        }
    }
}


#Preview {
    RecipeListScreen()
}

struct RecipeTabView: View {
    
    @ObservedObject var viewModel:RecipeViewModel
//        var filteredRecipes: [Recipe] {
//            viewModel.recipeList.filter { recipe in
//                (viewModel.searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(viewModel.searchText)) &&
//                (viewModel.selectedFilter == nil || recipe.cuisine.contains(viewModel.selectedFilter!.rawValue))
//            }
//        }
    
    @Binding var searchText: String
    @Binding var selectedFilter: Tag?
//    let filteredRecipes: [Recipe]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Recipes")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                    Toggle(isOn: .constant(false)) {
                        Text("")
                    }
                    .labelsHidden()
                    .toggleStyle(SwitchToggleStyle(tint: .accentColor))
                }
                .padding([.horizontal, .top])
                .padding(.bottom, 8)
                
                
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search recipes...", text: $viewModel.searchText)
                        .padding(.vertical, 8)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                .padding(.bottom, 8)
                
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        FilterButton(title: "All", isSelected: viewModel.selectedFilter == nil) {
                            viewModel.selectedFilter = nil
                        }
                        FilterButton(title: Tag.indian.rawValue, isSelected: viewModel.selectedFilter == .indian) {
                            viewModel.selectedFilter = .indian
                        }
                        FilterButton(title: Tag.brazilian.rawValue, isSelected: viewModel.selectedFilter == .brazilian) {
                            viewModel.selectedFilter = .brazilian
                        }
                        FilterButton(title: Tag.russian.rawValue, isSelected: viewModel.selectedFilter == .russian) {
                            viewModel.selectedFilter = .russian
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                }
                
                List {
                    ForEach(viewModel.filteredRecipes) { recipe in
//                    ForEach($viewModel.recipeList) { $recipe in  // this line for update actual data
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
                    }
                }
                .listStyle(.plain)
                .background(Color(.systemGroupedBackground))
            }
            .navigationBarHidden(true)
            .ignoresSafeArea(.keyboard, edges: .bottom)
        }
        
    }
}


