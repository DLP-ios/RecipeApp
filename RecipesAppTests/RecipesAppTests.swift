//
//  RecipesAppTests.swift
//  RecipesAppTests
//
//  Created by Dhuba Lakshmana Prasad on 10/10/25.
//

import XCTest
@testable import RecipesApp
import SwiftUI

class MockNetworkManager: UserNetworkManagerDelegate {
    var result: Result<RecipesModel, UserError> = .failure(.invalidURL)
    
    func getRecipeData(completion: @escaping (Result<RecipesModel, UserError>) -> Void) {
        completion(result)
    }
}

let sampleRecipe = Recipe(
    id: 1,
    name: "Spicy Tacos",
    ingredients: ["Tortillas", "Meat", "Salsa"],
    instructions: ["Cook", "Assemble", "Eat"],
    prepTimeMinutes: 15,
    cookTimeMinutes: 20,
    servings: 4,
    difficulty: .medium,
    cuisine: "Mexican",
    caloriesPerServing: 500,
    tags: ["Dinner", "Spicy"],
    userID: 101,
    image: "https://cdn.dummyjson.com/recipe-images/1.webp",
    rating: 4.5,
    reviewCount: 150,
    mealType: ["Lunch", "Dinner"]
)

// MARK: - RECIPE VIEW MODEL TESTS

final class RecipeViewModelTests: XCTestCase {
    
    var mockNetworkManager: MockNetworkManager!
    var viewModel: RecipeViewModel!
    
    override func setUp() {
        super.setUp()
        // Initialize the mock and inject it into the ViewModel
        mockNetworkManager = MockNetworkManager()
        viewModel = RecipeViewModel(networkManagerDelegate: mockNetworkManager)
    }
    
    override func tearDown() {
        viewModel = nil
        mockNetworkManager = nil
        super.tearDown()
    }
    
    // Test initial state of ViewModel
    func testInitialState() {
        XCTAssertTrue(viewModel.recipeList.isEmpty, "Recipe list should be empty initially.")
        XCTAssertNil(viewModel.isLoading, "isLoading should be nil initially.")
        XCTAssertEqual(viewModel.selectedFilter, .indian, "Default filter should be Indian.")
    }
    
    // Test successful API call
    func testFetchRecipeList_Success() {
        let expectedRecipes = [sampleRecipe]
        let mockModel = RecipesModel(recipes: expectedRecipes, total: 1, skip: 0, limit: 1)
        
        // Configure mock to return success
        mockNetworkManager.result = .success(mockModel)
        
        let expectation = XCTestExpectation(description: "Fetch recipes completes successfully")
        
        // Call fetch, which runs asynchronously
        viewModel.fetchRecipeList()
        
        // Wait for asynchronous code to complete (up to 1 second)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertFalse(self.viewModel.recipeList.isEmpty, "Recipe list should be populated.")
            XCTAssertEqual(self.viewModel.recipeList.first?.id, 1)
            XCTAssertFalse(self.viewModel.isLoading ?? true, "isLoading should be false after completion.")
            XCTAssertNil(self.viewModel.userError, "Error should be nil on success.")
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    // Test failed API call
    func testFetchRecipeList_Failure() {
        // Configure mock to return a failure
        mockNetworkManager.result = .failure(.invalidResponse)
        
        let expectation = XCTestExpectation(description: "Fetch recipes completes with failure")
        
        // Call fetch
        viewModel.fetchRecipeList()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertTrue(self.viewModel.recipeList.isEmpty, "Recipe list should remain empty on failure.")
            XCTAssertNotNil(self.viewModel.userError, "Error should be present on failure.")
            XCTAssertFalse(self.viewModel.isLoading ?? true, "isLoading should be false after completion.")
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    // Test filtering logic (assuming RecipeListScreen filtering is accessible)
    // NOTE: This tests the internal ViewModel properties used by the View
    func testFilteringLogic() {
        // 1. Setup Data with different cuisines
        let indianRecipe = Recipe(id: 2, name: "Curry", ingredients: [], instructions: [], prepTimeMinutes: 10, cookTimeMinutes: 10, servings: 2, difficulty: .easy, cuisine: "Indian", caloriesPerServing: 300, tags: [], userID: 102, image: "", rating: 4.0, reviewCount: 50, mealType: [])
        let mexicanRecipe = Recipe(id: 3, name: "Burrito", ingredients: [], instructions: [], prepTimeMinutes: 10, cookTimeMinutes: 10, servings: 2, difficulty: .easy, cuisine: "Mexican", caloriesPerServing: 300, tags: [], userID: 103, image: "", rating: 4.0, reviewCount: 50, mealType: [])
        
        viewModel.recipeList = [indianRecipe, mexicanRecipe, sampleRecipe] // Sample recipe is Mexican
        
        // 2. Test initial filter (Indian)
        viewModel.selectedFilter = .indian
        let filteredByIndian = viewModel.recipeList.filter { $0.cuisine.contains(viewModel.selectedFilter!.rawValue) }
        XCTAssertEqual(filteredByIndian.count, 1, "Should only show 1 Indian recipe.")
        XCTAssertEqual(filteredByIndian.first?.name, "Curry")

        // 3. Test filter change (Mexican)
        viewModel.selectedFilter = .mexican
        let filteredByMexican = viewModel.recipeList.filter { $0.cuisine.contains(viewModel.selectedFilter!.rawValue) }
        XCTAssertEqual(filteredByMexican.count, 2, "Should show 2 Mexican recipes.")

        // 4. Test search text (on Mexican results)
        viewModel.searchText = "Spicy"
        let searchedMexican = filteredByMexican.filter { $0.name.localizedCaseInsensitiveContains(viewModel.searchText) }
        XCTAssertEqual(searchedMexican.count, 1, "Should find the one spicy taco recipe.")
        XCTAssertEqual(searchedMexican.first?.name, "Spicy Tacos")
    }
}

// MARK: - MODEL AND UTILITY TESTS

final class RecipeModelTests: XCTestCase {
    
    // Test Difficulty enum color logic
    func testDifficultyColors() {
        XCTAssertEqual(Difficulty.easy.color, Color.green.opacity(0.8), "Easy difficulty should map to green.")
        XCTAssertEqual(Difficulty.medium.color, Color.orange.opacity(0.8), "Medium difficulty should map to orange.")
        XCTAssertEqual(Difficulty.hard.color, Color.red.opacity(0.8), "Hard difficulty should map to red.")
    }
    
    // Test Recipe struct Codable conformance (via sample data)
    func testRecipeIsCodable() {
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()
        
        do {
            let data = try encoder.encode(sampleRecipe)
            let decodedRecipe = try decoder.decode(Recipe.self, from: data)
            
            XCTAssertEqual(decodedRecipe.id, sampleRecipe.id)
            XCTAssertEqual(decodedRecipe.name, sampleRecipe.name)
            XCTAssertEqual(decodedRecipe.ingredients.count, sampleRecipe.ingredients.count)
        } catch {
            XCTFail("Recipe struct failed to encode/decode: \(error)")
        }
    }
}

final class RecipesAppTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
