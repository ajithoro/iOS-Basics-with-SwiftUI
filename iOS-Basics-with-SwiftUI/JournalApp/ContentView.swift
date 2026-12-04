//
//  ContentView.swift
//  JournalApp
//
//  Created by Ajit Horo on 22/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack {
            DayForcast(day: "Mon", high: 70, low: 50, isRainy: false)
            DayForcast(day: "Tue", high: 60, low: 40, isRainy: true)
        }
    }
}

struct DayForcast: View {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
    
    var imageName: String {
        if isRainy {
            return "cloud.rain.fill"
        } else {
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy {
            return Color.blue
        } else {
            return Color.yellow
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
            Image(systemName: imageName)
                .foregroundStyle(iconColor)
            Text("High: \(high)")
            Text("Low: \(low)")
        }
    }
}

struct HelloWorldView: View {
    var body: some View {
        VStack {
            Text("Knock Knock!!!")
                .padding()
                .background(Color.yellow, in: RoundedRectangle(cornerRadius: 8))
            Text("Who's there")
                .padding()
                .background(Color.teal, in: RoundedRectangle(cornerRadius: 8))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
