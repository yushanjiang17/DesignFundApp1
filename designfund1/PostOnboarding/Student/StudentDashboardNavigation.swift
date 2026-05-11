//
//  StudentDashboardNavigation.swift
//

import SwiftUI

enum StudentPostRoute: Hashable {
    case update
    case closedSummary
}

struct StudentProjectDashboardRoot: View {
    @ObservedObject var appState: AppState
    @State private var stack: [StudentPostRoute] = []

    var body: some View {
        NavigationStack(path: $stack) {
            ProjectDashboardView(appState: appState, navigate: { stack.append($0) })
                .navigationDestination(for: StudentPostRoute.self) { route in
                    switch route {
                    case .update:
                        StudentUpdateView(appState: appState)
                    case .closedSummary:
                        ProjectClosedView(appState: appState) {
                            stack = [.update]
                        } onViewBackers: {
                            stack = []
                        }
                    }
                }
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }
}
