//
//  DesignerMainTabView.swift
//

import SwiftUI

struct DesignerMainTabView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        TabView(selection: Binding(
            get: { appState.designerMainTabIndex },
            set: { appState.designerMainTabIndex = $0 }
        )) {
            NavigationStack {
                DiscoveryFeedRootView(appState: appState)
            }
            .tabItem {
                Label("Discover", systemImage: "safari.fill")
            }
            .tag(0)

            NavigationStack {
                DesignerBackedTabView(appState: appState)
            }
            .tabItem {
                Label("Backed", systemImage: "square.stack.fill")
            }
            .tag(1)

            NavigationStack {
                DesignerProfileView(appState: appState)
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(2)
        }
        .tint(FigmaOnboardingStyle.accent)
    }
}
