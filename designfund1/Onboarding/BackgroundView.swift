//
//  BackgroundView.swift
//  designfund1 — 设计师背景与支持方式。
//

import SwiftUI

struct BackgroundView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var disciplines: Set<String> = ["GRAPHIC DESIGN"]
    @State private var support: SupportKind = .mentor

    enum SupportKind: Hashable {
        case fund
        case mentor
    }

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar(helpOpacity: 0.6) },
            content: {
                VStack(alignment: .leading, spacing: 35) {
                    Text("[ DESIGNER PATH ]")
                        .font(FigmaOnboardingStyle.pathBadge)
                        .textCase(.uppercase)
                        .padding(.horizontal, 17)
                        .padding(.vertical, 5)
                        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
                    VStack(alignment: .leading, spacing: 3) {
                        Text("STEP 2 OF 3")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                            .kerning(1.2)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                        ProgressLineBar(
                            filledFraction: 2.0 / 3.0,
                            track: FigmaOnboardingStyle.progressTrack,
                            fill: FigmaOnboardingStyle.accent
                        )
                        Text("BACKGROUND")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                            .kerning(1.2)
                            .foregroundStyle(FigmaOnboardingStyle.accent)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 0) {
                    Text("Your design")
                    Text("background")
                }
                .font(FigmaOnboardingStyle.title40)
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 24) {
                    Text("PRIMARY DISCIPLINE")
                        .font(FigmaOnboardingStyle.labelUppercase)
                    FlowChips(
                        options: designerDisciplineChips,
                        selected: $disciplines,
                        useBlueWhenSelected: false
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 24) {
                    Text("DESIRED SUPPORT STYLE")
                        .font(FigmaOnboardingStyle.labelUppercase)
                    VStack(spacing: 24) {
                        supportCard(
                            name: "Fund",
                            isSelected: support == .fund,
                            isBlue: false,
                            body: "Back projects financially. Set your own\ncontribution amount."
                        ) { support = .fund }
                        supportCard(
                            name: "Mentor",
                            isSelected: support == .mentor,
                            isBlue: true,
                            body: "Offer feedback, critique, and career\nguidance alongside funding."
                        ) { support = .mentor }
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                Text("Almost there. Your background helps us tailor\nyour experience.")
                    .font(FigmaOnboardingStyle.body16)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                    .padding(.top, 32)
                DFBlackButton(title: "CONTINUE", horizontalPadding: 48) {
                    path.append(.interests)
                    appState.setProgressForRoute(.interests)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 8)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(16, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.background) }
    }

    @ViewBuilder
    private func supportCard(
        name: String,
        isSelected: Bool,
        isBlue: Bool,
        body: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 0) {
                Rectangle()
                    .fill(FigmaOnboardingStyle.progressTrackDesigner)
                    .frame(height: 181)
                    .overlay(alignment: .bottom) { Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 1) }
                VStack(alignment: .leading, spacing: 12) {
                    Text(name)
                        .font(FigmaOnboardingStyle.statHeading)
                        .foregroundStyle((isSelected && isBlue) ? FigmaOnboardingStyle.accent : FigmaOnboardingStyle.primaryText)
                    Text(.init(body))
                        .font(FigmaOnboardingStyle.body16)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    HStack {
                        Text(isSelected ? "SELECTED" : "SELECT PATH")
                            .font(FigmaOnboardingStyle.manropeUI(16, weight: .bold))
                            .textCase(.uppercase)
                            .foregroundStyle(isSelected && isBlue ? FigmaOnboardingStyle.accent : FigmaOnboardingStyle.primaryText)
                        Spacer()
                    }
                }
                .padding(12)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(FigmaOnboardingStyle.white)
            .overlay(
                RoundedRectangle(cornerRadius: 0)
                    .stroke(
                        (isSelected && isBlue) ? FigmaOnboardingStyle.accent : FigmaOnboardingStyle.black,
                        lineWidth: (isSelected && isBlue) ? 2 : 2
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
