//
//  CustomTabBar.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: TabSelection
    var body: some View {
        HStack {
            TabBarItem(iconName: "book.closed.fill", title: "Recipes", tab: .recipes, selectedTab: $selectedTab)
            TabBarItem(iconName: "heart.fill", title: "Favorites", tab: .favorites, selectedTab: $selectedTab)
            TabBarItem(iconName: "cart.fill", title: "Shopping", tab: .shopping, selectedTab: $selectedTab)
        }
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: -5)
    }
}

struct TabBarItem: View {
    let iconName: String
    let title: String
    //    let isSelected: Bool
    let tab: TabSelection
    @Binding var selectedTab: TabSelection // Accepts a binding
    var isSelected: Bool {
        selectedTab == tab
    }
    var body: some View {
        Button(action: {
            // Action to update the selected tab state
            selectedTab = tab
        }) {
            VStack {
                Image(systemName: iconName)
                    .font(.title2)
                    .foregroundColor(isSelected ? .accentColor : .gray)
                Text(title)
                    .font(.caption2)
                    .foregroundColor(isSelected ? .accentColor : .gray)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    //    CustomTabBar(selectedTab: TabSelection.recipes)
}
