//
//  FeaturePage.swift
//  OnboardingFlow
//
//  Created by Ajit Horo on 22/11/2026.
//

import SwiftUI

struct FeaturePage: View {
    var body: some View {
        VStack {
            Text("Features")
                .font(.title)
                .fontWeight(.semibold)
                .padding(.bottom)
            FeatureCard(imageName: "person.2.square.stack.fill", description: "A multiline description about a feature paired with the image on the left.")
            FeatureCard(imageName: "quote.bubble.fill", description: "Short Summary")
        }
        .padding(10)
    }
}

struct FeatureCard: View {
    let imageName: String
    let description: String
    
    var body: some View {
        HStack {
            Image(systemName: imageName)
                .font(.largeTitle)
                .frame(width: 50)
                .padding(.trailing, 10)
            Text(description)
            Spacer()
        }
        .padding()
        .background(.tint, in: RoundedRectangle(cornerRadius: 12))
        .foregroundStyle(.white)
    }
}

#Preview {
    FeaturePage()
}
