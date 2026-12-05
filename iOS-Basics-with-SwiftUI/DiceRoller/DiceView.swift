//
//  DiceView.swift
//  DiceRoller
//
//  Created by Ajit Horo on 05/12/2026.
//

import SwiftUI

struct DiceView: View {
    @State private var noOfPips: Int = 1
    
    var body: some View {
        VStack {
            Image(systemName: "die.face.\(noOfPips).fill")
                .resizable()
                .frame(maxWidth: 100, maxHeight: 100)
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(.black, .white)
            
            Button("Roll") {
                withAnimation {
                    noOfPips = Int.random(in: 1...6)
                }
            }
            .buttonStyle(.bordered)
        }
        .padding()
        
    }
}

#Preview {
    DiceView()
}
