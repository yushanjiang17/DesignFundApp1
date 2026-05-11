//
//  InterestsView.swift
//  designfund1 — 设计师兴趣与机构偏好。
//

import SwiftUI

struct InterestsView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var themes: Set<String> = [
        "Sustainability", "Technology", "Experimental"
    ]
    @State private var schools: Set<String> = ["Any school"]

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 12) {
                    Text("[ DESIGNER PATH ]")
                        .font(FigmaOnboardingStyle.pathBadge)
                        .textCase(.uppercase)
                        .padding(.horizontal, 17)
                        .padding(.vertical, 4)
                        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
                    HStack {
                        Text("STEP 3 OF 3")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                        Spacer()
                        Text("INTERESTS")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                            .foregroundStyle(FigmaOnboardingStyle.stepBlue)
                    }
                    ProgressLineBar(
                        filledFraction: 1,
                        track: FigmaOnboardingStyle.progressTrack,
                        fill: FigmaOnboardingStyle.accent
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("What kinds of")
                        Text("projects do you")
                        Text("want to see?")
                    }
                    .font(FigmaOnboardingStyle.title40)
                    .lineSpacing(10)
                    Text("We'll curate your feed based on this.\nSelect at least three themes that\nresonate with your practice.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 16) {
                    Text("PROJECT THEMES")
                        .font(FigmaOnboardingStyle.labelUppercase)
                    FlowChips(
                        options: designerProjectThemes,
                        selected: $themes,
                        useBlueWhenSelected: true,
                        useNaturalCase: true
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("TARGET INSTITUTIONS")
                            .font(FigmaOnboardingStyle.labelUppercase)
                        Spacer()
                        Text("OPTIONAL")
                            .font(FigmaOnboardingStyle.caption12)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    }
                    FlowChips(
                        options: designerTargetSchools,
                        selected: $schools,
                        useBlueWhenSelected: true,
                        useNaturalCase: true
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                HStack(spacing: 12) {
                    Text("SEE PROJECTS")
                        .font(FigmaOnboardingStyle.buttonLabel)
                        .textCase(.uppercase)
                        .foregroundStyle(FigmaOnboardingStyle.white)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(FigmaOnboardingStyle.white)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 80)
                .padding(.vertical, 24)
                .background(FigmaOnboardingStyle.black)
                .onTapGesture {
                    path.append(.confirmation)
                    appState.setProgressForRoute(.confirmation)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 32)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(14, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.interests) }
    }
}
