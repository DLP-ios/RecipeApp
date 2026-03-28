//
//  NutritionView.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct NutritionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader(title: "Nutrition (per serving)")
            
            HStack {
                HStack(spacing: 5) {
                    Image(systemName: "flame.fill")
                        .foregroundColor(.red)
                    Text("425 cal .")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                
                HStack(spacing: 5) {
                    Image(systemName: "timelapse")
                        .foregroundColor(.orange)
                    Text("18g protein .")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                
                HStack(spacing: 5) {
                    Image(systemName: "square.fill")
                        .foregroundColor(.orange)
                    Text("45g carbs")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
            }
            
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 5)
    }
}

//#Preview {
//    NutritionView()
//}
