//
//  MainAppRoot.swift — Onboarding 完成后的 Tab 外壳（按角色分支）。
//

import SwiftUI

struct MainAppRoot: View {
    @ObservedObject var appState: AppState

    var body: some View {
        Group {
            switch appState.selectedRole {
            case .student:
                StudentMainTabView(appState: appState)
            case .designer:
                DesignerMainTabView(appState: appState)
            case .none:
                Text("Choose a role in onboarding.")
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground.ignoresSafeArea(edges: .bottom))
        .frame(maxWidth: FigmaOnboardingStyle.designReferenceWidth)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
