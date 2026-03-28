//
//  IngredientsListView.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct IngredientsListView: View {
    let ingredients: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(ingredients.indices, id: \.self) { index in
                HStack(alignment: .top, spacing: 10) {
                    Circle()
                        .fill(Color.gray)
                        .frame(width: 6, height: 6)
                        .offset(y: 8)
                    Text(ingredients[index])
                        .font(.body)
                }
            }
        }
        .padding(.leading, 5)
    }
}

//#Preview {
//    IngredientsListView()
//}
