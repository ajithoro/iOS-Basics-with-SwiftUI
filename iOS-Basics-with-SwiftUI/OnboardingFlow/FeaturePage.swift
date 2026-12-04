//
//  FeaturePage.swift
//  OnboardingFlow
//
//  Created by Ajit Horo on 22/11/2026.
//

import SwiftUI

struct FeaturePage: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("Features")
                .font(.title)
                .fontWeight(.semibold)
                .padding(.bottom)
                .padding(.top, 100)
            FeatureCard(imageName: "person.2.crop.square.stack.fill", description: "A multiline description about a feature paired with the image on the left.")
            FeatureCard(imageName: "quote.bubble.fill", description: "Short Summary")
            Spacer()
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
        .background( RoundedRectangle(cornerRadius: 12)
            .foregroundStyle(.tint)
            .opacity(0.25)
            .brightness(-0.4))
        .foregroundStyle(.white)
    }
}

#Preview {
    FeaturePage()
        .frame(maxHeight: .infinity)
        .background(Gradient(colors: gradientColors))
        .foregroundStyle(.white)
}
