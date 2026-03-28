//
//  RecipesAppApp.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 10/10/25.
//

import SwiftUI

@main
struct RecipesAppApp: App {
//    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
//            ContentView()
            RecipeListScreen()
//                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
