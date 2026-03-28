//
//  BookmarkDataManager.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 13/11/25.
//

/*
import CoreData
import SwiftUI

final class BookmarkDataManager {
    
    static let shared = BookmarkDataManager()
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    private init() {
        container = NSPersistentContainer(name: "RecipesApp")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data error: \(error.localizedDescription)")
            }
        }
        context = container.viewContext
    }
    
    func fetchBookmarks() -> [RecipeEntity] {
        let request: NSFetchRequest<RecipeEntity> = RecipeEntity.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }
    
    func isBookmarked(recipeID: Int) -> Bool {
        fetchBookmarks().contains { Int($0.id) == recipeID }
    }
    
    func addBookmark(for recipe: Recipe) {
        guard !isBookmarked(recipeID: recipe.id) else { return }
        let entity = RecipeEntity(context: context)
        entity.id = Int64(recipe.id)
        entity.name = recipe.name
        saveContext()
    }
    
    func removeBookmark(for recipe: Recipe) {
        let bookmarks = fetchBookmarks().filter { Int($0.id) == recipe.id }
        bookmarks.forEach { context.delete($0) }
        saveContext()
    }
    
    private func saveContext() {
        do {
            try context.save()
        } catch {
            print("❌ Core Data Save Error:", error.localizedDescription)
        }
    }
    
}

*/

//
//  BookmarkDataManager.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 13/11/25.
//

import CoreData
import SwiftUI

final class BookmarkDataManager {
    
    static let shared = BookmarkDataManager()
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    private init() {
        container = NSPersistentContainer(name: "RecipesApp")   // must match .xcdatamodeld EXACT name
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data error: \(error.localizedDescription)")
            }
        }
        context = container.viewContext
    }
    
    // MARK: - Fetch All
    func fetchAllRecipes() -> [RecipeEntity] {
        let request: NSFetchRequest<RecipeEntity> = RecipeEntity.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }
    
    // MARK: - Fetch by ID
    func fetchRecipe(by id: Int) -> RecipeEntity? {
        let request: NSFetchRequest<RecipeEntity> = RecipeEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)
        return (try? context.fetch(request))?.first
    }
    
    // MARK: - Save or Update Full Recipe List
    func saveOrUpdateRecipes(_ recipes: [Recipe]) {
        
        for recipe in recipes {
            let entity = fetchRecipe(by: recipe.id) ?? RecipeEntity(context: context)
            
            // Base Fields
            entity.id = Int64(recipe.id)
            entity.name = recipe.name
            entity.cuisine = recipe.cuisine
            entity.image = recipe.image
            entity.rating = recipe.rating
            entity.reviewCount = Int64(recipe.reviewCount)
            entity.prepTimeMinutes = Int64(recipe.prepTimeMinutes)
            entity.cookTimeMinutes = Int64(recipe.cookTimeMinutes)
            entity.servings = Int64(recipe.servings)
            entity.caloriesPerServing = Int64(recipe.caloriesPerServing)
            entity.difficulty = recipe.difficulty.rawValue
            
            // Bookmark sync
            entity.isFav = recipe.isFav ?? false
            
            // MARK: - Transformable Arrays
            entity.ingredients = recipe.ingredients as NSObject
            entity.instructions = recipe.instructions as NSObject
            entity.tags = recipe.tags as NSObject
            entity.mealType = recipe.mealType as NSObject
        }
        
        saveContext()
    }
    
    // MARK: - Update Favorite Only
    func updateFavorite(id: Int, isFav: Bool) {
        if let entity = fetchRecipe(by: id) {
            entity.isFav = isFav
            saveContext()
        }
    }
    
    // MARK: - Convert Core Data Entity → Model
    func convertToModel(_ entity: RecipeEntity) -> Recipe {
        return Recipe(
            id: Int(entity.id),
            name: entity.name ?? "",
            ingredients: entity.ingredients as? [String] ?? [],
            instructions: entity.instructions as? [String] ?? [],
            prepTimeMinutes: Int(entity.prepTimeMinutes),
            cookTimeMinutes: Int(entity.cookTimeMinutes),
            servings: Int(entity.servings),
            difficulty: Difficulty(rawValue: entity.difficulty ?? "Easy") ?? .easy,
            cuisine: entity.cuisine ?? "",
            caloriesPerServing: Int(entity.caloriesPerServing),
            tags: entity.tags as? [String] ?? [],
            userID: 0,
            image: entity.image ?? "",
            rating: entity.rating,
            reviewCount: Int(entity.reviewCount),
            mealType: entity.mealType as? [String] ?? [],
            isFav: entity.isFav
        )
    }
    
    // MARK: - Save changes
    private func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("❌ Core Data Save Error:", error.localizedDescription)
            }
        }
    }
}

