//
//  ConfirmationView.swift
//  designfund1 — 加入成功与后续步骤说明。
//

import SwiftUI

struct ConfirmationView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("[ SUCCESSFUL JOIN ]")
                                .font(FigmaOnboardingStyle.pathBadge)
                                .kerning(1.4)
                                .foregroundStyle(FigmaOnboardingStyle.stepBlue)
                            Text("You're in.")
                                .font(FigmaOnboardingStyle.newsreaderTitle(64))
                                .kerning(-1.28)
                            Text("Welcome to DesignFund — a\ncommunity of designers\nsupporting the next generation.")
                                .font(FigmaOnboardingStyle.body18)
                                .foregroundStyle(FigmaOnboardingStyle.bodyAlt)
                        }
                        Spacer()
                    }
                }
                .padding(26)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(FigmaOnboardingStyle.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 0)
                        .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
                )
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 0) {
                    step(1, title: "VERIFICATION PROCESS", body: "We'll verify your account within 24 hours\nand send a confirmation email.")
                    step(2, title: "COMMUNITY VISIBILITY", body: "Your project or profile will be visible to\nmatched designers and students in your\ndiscipline.")
                    step(3, title: "PROFILE MANAGEMENT", body: "You can edit your profile and project\ndetails anytime before going live.")
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(spacing: 24) {
                    DFPrimaryLoadingButton(
                        title: "GO TO DASHBOARD",
                        isBusy: false,
                        horizontalPadding: 48
                    ) {
                        await MainActor.run {
                            appState.completeOnboardingFromConfirmation()
                            path = []
                        }
                    }
                    Button {
                        appState.completeOnboardingFromConfirmation()
                        path = []
                    } label: {
                        Text("VIEW PUBLIC PROFILE")
                            .font(FigmaOnboardingStyle.buttonLabel)
                            .textCase(.uppercase)
                            .kerning(1.4)
                            .foregroundStyle(FigmaOnboardingStyle.black)
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 50)
                            .padding(.vertical, 26)
                            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 8)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.confirmation) }
    }

    @ViewBuilder
    private func step(_ n: Int, title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 23) {
            Text(String(format: "%02d", n))
                .font(FigmaOnboardingStyle.newsreaderTitle(40))
                .foregroundStyle(FigmaOnboardingStyle.stepBlue)
            VStack(alignment: .leading, spacing: 11) {
                Text(title)
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .bold))
                    .kerning(0.7)
                    .textCase(.uppercase)
                Text(.init(body))
                    .font(FigmaOnboardingStyle.body16)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 50)
        .padding(.horizontal, 16)
        .overlay(alignment: .top) { Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2) }
    }
}
