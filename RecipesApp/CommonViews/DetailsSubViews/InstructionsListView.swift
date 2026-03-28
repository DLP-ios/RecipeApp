//
//  InstructionsListView.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import SwiftUI

struct InstructionsListView: View {
    let instructions: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            ForEach(instructions.indices, id: \.self) { index in
                HStack(alignment: .top, spacing: 10) {
                    Text("\(index + 1)")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 25, height: 25)
                        .background(Color.accentColor)
                        .clipShape(Circle())
                    
                    Text(instructions[index])
                        .font(.body)
                }
            }
        }
        .padding(.leading, 5)
    }
}

//#Preview {
//    InstructionsListView()
//}
