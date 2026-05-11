//
//  VerifyView.swift
//  designfund1 — 设计师身份验证（第一步）。
//

import SwiftUI

struct VerifyView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var portfolio: String = ""
    @State private var email: String = ""
    @State private var password: String = ""

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 11) {
                    Text("[ DESIGNER PATH ]")
                        .font(FigmaOnboardingStyle.pathBadge)
                        .textCase(.uppercase)
                        .padding(.horizontal, 13)
                        .padding(.vertical, 5)
                        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
                    VStack(alignment: .leading, spacing: 3) {
                        Text("STEP 1 OF 3")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                            .kerning(1.2)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                        ProgressLineBar(
                            filledFraction: 1.0 / 3.0,
                            track: FigmaOnboardingStyle.progressTrackDesigner,
                            fill: FigmaOnboardingStyle.accent
                        )
                        Text("VERIFY")
                            .font(FigmaOnboardingStyle.pathBadge)
                            .kerning(0.7)
                            .foregroundStyle(FigmaOnboardingStyle.accent)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 11) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Verify your design")
                        Text("background")
                    }
                    .font(FigmaOnboardingStyle.title40)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text("We verify all backers are working or\npracticing designers — this protects the\ncommunity.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 32) {
                    verifyField("PORTFOLIO OR LINKEDIN URL", text: $portfolio, placeholder: "https://…", size: 16)
                    verifyField("EMAIL", text: $email, placeholder: "name@studio.com", size: 16)
                    verifyField("PASSWORD", text: $password, placeholder: "••••••••", size: 16, secure: true)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                DFBlackButton(title: "CONTINUE", horizontalPadding: 80) {
                    path.append(.background)
                    appState.setProgressForRoute(.background)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 16)
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "info.circle")
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                    Text("We'll do a quick manual review —\nusually within 24 hours.")
                        .font(FigmaOnboardingStyle.body16)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                .padding(25)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(FigmaOnboardingStyle.white)
                .overlay(Rectangle().stroke(FigmaOnboardingStyle.borderLight, lineWidth: 1))
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 16)
                .padding(.bottom, 32)
            },
            footnoteSize: FigmaOnboardingStyle.footnote10,
            logoSize: FigmaOnboardingStyle.manropeUI(16, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.verify) }
    }

    @ViewBuilder
    private func verifyField(_ name: String, text: Binding<String>, placeholder: String, size: CGFloat, secure: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(name)
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                .kerning(0.7)
                .textCase(.uppercase)
                .foregroundStyle(FigmaOnboardingStyle.black)
            Group {
                if secure {
                    SecureField("", text: text, prompt: Text(placeholder).foregroundStyle(FigmaOnboardingStyle.placeholder))
                } else {
                    TextField("", text: text, prompt: Text(placeholder).foregroundStyle(FigmaOnboardingStyle.placeholder))
                }
            }
            .font(FigmaOnboardingStyle.manropeUI(size))
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(FigmaOnboardingStyle.white)
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
        }
    }
}
