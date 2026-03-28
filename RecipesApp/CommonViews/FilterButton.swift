//
//  FilterButtons.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .padding(.horizontal, 15)
                .padding(.vertical, 8)
                .background(isSelected ? Color.accentColor : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
    }
}

//#Preview {
//    FilterButton(title: "All", isSelected: selectedFilter == nil)
//}
