//
//  ContentView.swift
//  DiceRoller
//
//  Created by Ajit Horo on 05/12/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var noOfDice: Int = 1
    
    var body: some View {
        VStack {
            Text("Dice Roller")
                .font(.largeTitle.lowercaseSmallCaps())
                .foregroundStyle(.white)
            HStack {
                ForEach(1...noOfDice, id: \.description) { _ in
                    DiceView()
                }
            }
            HStack {
                Button("Remove Dice", systemImage: "minus.circle.fill") {
                    withAnimation {
                        noOfDice -= 1
                    }
                }
                .disabled(noOfDice == 1)
                
                Button("Add Dice", systemImage: "plus.circle.fill") {
                    withAnimation {
                        noOfDice += 1
                    }
                }
                .disabled(noOfDice == 5)
            }
            .padding()
            .labelStyle(.iconOnly)
            .font(.title)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.appBackground)
        .tint(.white)
    }
}

#Preview {
    ContentView()
}
