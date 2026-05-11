//
//  OnboardingContainerView.swift
//  designfund1
//

import SwiftUI

struct OnboardingContainerView: View {
    @ObservedObject var appState: AppState
    @State private var path: [OnboardingRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            LandingView(path: $path, appState: appState)
                .navigationDestination(for: OnboardingRoute.self) { route in
                    switch route {
                    case .landing:
                        EmptyView()
                    case .roleSelection:
                        RoleSelectionView(path: $path, appState: appState)
                    case .signup:
                        SignupView(path: $path, appState: appState)
                    case .profile:
                        ProfileView(path: $path, appState: appState)
                    case .project:
                        ProjectView(path: $path, appState: appState)
                    case .verify:
                        VerifyView(path: $path, appState: appState)
                    case .background:
                        BackgroundView(path: $path, appState: appState)
                    case .interests:
                        InterestsView(path: $path, appState: appState)
                    case .confirmation:
                        ConfirmationView(path: $path, appState: appState)
                    }
                }
        }
        // 不隐藏导航栏时系统会插入顶栏/返回；与自定义头重叠并出现圆角返回钮
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        // 版心不超过 iPhone 17 Pro Max 逻辑宽 440，更窄设备用满宽（勿用 GeometryReader 包 NavigationStack，易引发测量异常）
        .frame(maxWidth: FigmaOnboardingStyle.designReferenceWidth)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .clipped()
    }
}

#Preview {
    OnboardingContainerView(appState: AppState())
}
