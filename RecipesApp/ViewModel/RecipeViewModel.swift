//
//  RecipeViewModel.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import Foundation

/*
 class RecipeViewModel: ObservableObject {
 
 private let networkManagerDelegate: UserNetworkManagerDelegate
 
 @Published var recipeList: [Recipe] = []
 @Published var isLoading: Bool?
 @Published var userError: UserError?
 
 @Published var searchText: String = ""
 @Published var selectedFilter: Tag? = .indian // Default selected filter
 
 //    @Published var filteredRecipes: [Recipe] = []
 
 var filteredRecipes: [Recipe] {
 recipeList.filter { recipe in
 (searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchText)) &&
 (selectedFilter == nil || recipe.cuisine.contains(selectedFilter!.rawValue))
 }
 }
 
 init(networkManagerDelegate: UserNetworkManagerDelegate = NetworkManager()) {
 self.networkManagerDelegate = networkManagerDelegate
 fetchRecipeList()
 }
 
 func fetchRecipeList() {
 isLoading = true
 
 networkManagerDelegate.getRecipeData { result in
 
 switch result {
 case .success(let model):
 print(model)
 DispatchQueue.main.async {
 self.recipeList = model.recipes
 // Ensure isFav defaults to false when nil
 for index in self.recipeList.indices {
 self.recipeList[index].isFav = self.recipeList[index].isFav ?? false
 }
 }
 
 case .failure(let error):
 self.userError = UserError.customError(error: error)
 }
 DispatchQueue.main.async {
 self.isLoading = false
 }
 }
 }
 func backButtonTapped() {
 // Logic for navigation back
 
 print("Back button tapped")
 }
 func mapPinTapped() {
 // Logic for viewing location (if applicable, or for saving)
 print("Map pin/location tapped")
 }
 
 func toggleFavorite(for recipe: Recipe) {
 if let index = recipeList.firstIndex(where: { $0.id == recipe.id }) {
 recipeList[index].isFav?.toggle()
 }
 }
 }
 */



//  ============================================================================================================================

/*
@MainActor
final class RecipeViewModel: ObservableObject {
    private let networkManagerDelegate: UserNetworkManagerDelegate
    private let dataManager = BookmarkDataManager.shared
    
    @Published var recipeList: [Recipe] = []
    @Published var isLoading: Bool?
    @Published var userError: UserError?
    @Published var searchText: String = ""
    @Published var selectedFilter: Tag? = .indian
    
    var filteredRecipes: [Recipe] {
        recipeList.filter { recipe in
            (searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchText)) &&
            (selectedFilter == nil || recipe.cuisine.contains(selectedFilter!.rawValue))
        }
    }
    
    init(networkManagerDelegate: UserNetworkManagerDelegate = NetworkManager()) {
        self.networkManagerDelegate = networkManagerDelegate
        fetchRecipeList()
    }
    
    func fetchRecipeList() {
        isLoading = true
        
        networkManagerDelegate.getRecipeData { [weak self] result in
            guard let self else { return }
            
            switch result {
            case .success(let model):
                DispatchQueue.main.async {
                    self.recipeList = model.recipes.map { recipe in
                        var updatedRecipe = recipe
                        // ✅ Check bookmark state from Core Data
                        updatedRecipe.isFav = self.dataManager.isBookmarked(recipeID: recipe.id)
                        return updatedRecipe
                    }
                }
            case .failure(let error):
                DispatchQueue.main.async{
                    self.userError = UserError.customError(error: error)
                }
            }
            DispatchQueue.main.async {
                self.isLoading = false
            }
        }
    }
    
    // ✅ Toggle bookmark in memory + Core Data
    func toggleFavorite(for recipe: Recipe) {
        guard let index = recipeList.firstIndex(where: { $0.id == recipe.id }) else { return }
        recipeList[index].isFav?.toggle()
        
        if recipeList[index].isFav == true {
            dataManager.addBookmark(for: recipeList[index])
        } else {
            dataManager.removeBookmark(for: recipeList[index])
        }
    }
}*/


//  ============================================================================================================================

@MainActor
final class RecipeViewModel: ObservableObject {
    
    private let networkManagerDelegate: UserNetworkManagerDelegate
    private let dataManager = BookmarkDataManager.shared
    
    @Published var recipeList: [Recipe] = []
    @Published var isLoading: Bool?
    @Published var userError: UserError?
    @Published var searchText: String = ""
    @Published var selectedFilter: Tag? = .indian
    
    var favoriteRecipes: [Recipe] {
        recipeList.filter { $0.isFav == true }
    }

    
    var filteredRecipes: [Recipe] {
        recipeList.filter { recipe in
            (searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchText)) &&
            (selectedFilter == nil || recipe.cuisine.contains(selectedFilter!.rawValue))
        }
    }
    
    init(networkManagerDelegate: UserNetworkManagerDelegate = NetworkManager()) {
        self.networkManagerDelegate = networkManagerDelegate
        fetchRecipeList()
    }
    
    // MARK: - Fetch Recipe List (Online + Offline Support)
    func fetchRecipeList() {
        isLoading = true
        
        networkManagerDelegate.getRecipeData { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let model):
                DispatchQueue.main.async {
                    
                    var recipes = model.recipes
                    
                    // 1️⃣ Merge local bookmarks into API recipes
                    let savedEntities = self.dataManager.fetchAllRecipes()
                    
                    for i in recipes.indices {
                        if let match = savedEntities.first(where: { Int($0.id) == recipes[i].id }) {
                            recipes[i].isFav = match.isFav
                        } else {
                            recipes[i].isFav = false
                        }
                    }
                    
                    // 2️⃣ Save the full updated list to Core Data
                    self.dataManager.saveOrUpdateRecipes(recipes)
                    
                    // 3️⃣ Update UI
                    self.recipeList = recipes
                    self.isLoading = false
                }
                
            case .failure(let error):
                DispatchQueue.main.async {
                    self.userError = UserError.customError(error: error)
                    
                    // 4️⃣ Load full offline data if API fails
                    let offlineEntities = self.dataManager.fetchAllRecipes()
                    self.recipeList = offlineEntities.map { self.dataManager.convertToModel($0) }
                    
                    self.isLoading = false
                }
            }
        }
    }
    
    // MARK: - Toggle Favorite (UI + Core Data)
    func toggleFavorite(for recipe: Recipe) {
        guard let index = recipeList.firstIndex(where: { $0.id == recipe.id }) else { return }
        
        // Toggle in-memory
        recipeList[index].isFav?.toggle()
        
        // Sync with Core Data
        dataManager.updateFavorite(
            id: recipe.id,
            isFav: recipeList[index].isFav ?? false
        )
    }
}


enum Tag: String {
    case indian = "Indian"
    case brazilian = "Brazilian"
    case russian = "Russian"
    case mexican = "Mexican"
    case turkish = "Turkish"
}

enum TabSelection: String {
    case recipes
    case favorites
    case shopping
}

