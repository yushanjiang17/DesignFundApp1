//
//  ProfileView.swift
//  designfund1 — 学生学业信息。
//

import SwiftUI

struct ProfileView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var school: String = ""
    @State private var year: String = ""
    @State private var portfolio: String = ""
    @State private var selectedDisciplines: Set<String> = ["INDUSTRIAL DESIGN"]

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar(helpOpacity: 0.6) },
            content: {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("STEP 02 OF 03 — PROFILE")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                            .kerning(1.2)
                            .textCase(.uppercase)
                        Spacer()
                        Text("66%")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                            .foregroundStyle(FigmaOnboardingStyle.stepBlue)
                    }
                    ProgressLineBar(
                        filledFraction: 2.0 / 3.0,
                        track: FigmaOnboardingStyle.progressTrackAlt,
                        fill: FigmaOnboardingStyle.accent
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 16)
                VStack(alignment: .leading, spacing: 16) {
                    Text("[ STUDENT PATH ]")
                        .font(FigmaOnboardingStyle.pathBadge)
                        .kerning(0.7)
                        .foregroundStyle(FigmaOnboardingStyle.stepBlue)
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Tell us")
                        Text("about your")
                        Text("studies")
                    }
                    .font(FigmaOnboardingStyle.newsreaderTitle(64))
                    .kerning(-1.28)
                    .lineSpacing(6)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text("Your academic background helps\nmentors and funders understand the\ncontext of your creative practice.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 47) {
                    DFFormField(label: "SCHOOL NAME", text: $school, placeholder: "e.g. RISD, Central Saint Martins...")
                    VStack(alignment: .leading, spacing: 24) {
                        Text("MAJOR / DISCIPLINE")
                            .font(FigmaOnboardingStyle.labelUppercase)
                            .kerning(0.7)
                        FlowChips(
                            options: profileDisciplineOptions,
                            selected: $selectedDisciplines,
                            useBlueWhenSelected: false
                        )
                    }
                    DFFormField(label: "EXPECTED GRADUATION YEAR", text: $year, placeholder: "YYYY")
                    VStack(alignment: .leading, spacing: 12) {
                        DFFormField(
                            label: "PORTFOLIO URL (OPTIONAL)",
                            text: $portfolio,
                            placeholder: "https://…"
                        )
                        Text("You can add this later if your work is still in progress.")
                            .font(FigmaOnboardingStyle.caption12)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    }
                    HStack(spacing: 8) {
                        DFBlackButton(title: "CONTINUE", horizontalPadding: 0, verticalPadding: 20) {
                            path.append(.project)
                            appState.setProgressForRoute(.project)
                        }
                        .frame(maxWidth: 208)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 32)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.profile) }
    }
}
