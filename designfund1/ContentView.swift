//
//  ContentView.swift
//  designfund1
//
//  Created by Sabrina Jiang on 4/27/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @StateObject private var appState = AppState()

    var body: some View {
        ZStack {
            FigmaOnboardingStyle.screenBackground
                .ignoresSafeArea()

            if appState.onboardingComplete {
                MainAppRoot(appState: appState)
            } else {
                OnboardingContainerView(appState: appState)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
