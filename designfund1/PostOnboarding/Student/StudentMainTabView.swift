//
//  StudentMainTabView.swift
//

import SwiftUI

struct StudentMainTabView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        TabView(selection: Binding(
            get: { appState.studentMainTabIndex },
            set: { appState.studentMainTabIndex = $0 }
        )) {
            NavigationStack {
                StudentProjectDashboardRoot(appState: appState)
            }
            .tabItem {
                Label("My project", systemImage: "doc.text.fill")
            }
            .tag(0)

            NavigationStack {
                StudentMessagesListView(appState: appState)
            }
            .tabItem {
                Label("Messages", systemImage: "bubble.left.and.bubble.right.fill")
            }
            .tag(1)

            NavigationStack {
                StudentProfileTabView(appState: appState)
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(2)
        }
        .tint(FigmaOnboardingStyle.accent)
        .preferredColorScheme(.light)
    }
}
