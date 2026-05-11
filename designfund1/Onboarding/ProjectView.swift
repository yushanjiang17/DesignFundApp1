//
//  ProjectView.swift
//  designfund1 — 学生项目信息。
//

import SwiftUI

struct ProjectView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var title: String = ""
    @State private var short: String = ""
    @State private var funding: String = "0.00"
    @State private var fundChips: Set<String> = ["SOFTWARE / TOOLS"]

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 16) {
                    pathTag
                    HStack {
                        Text("STEP 3 OF 3")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                            .kerning(1.2)
                        Spacer()
                        Text("100%")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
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
                        Text("Tell us about")
                        Text("your project")
                    }
                    .font(FigmaOnboardingStyle.newsreaderTitle(64))
                    .lineSpacing(0)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text("You can edit everything before going live.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.bodyAlt)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 24)
                VStack(alignment: .leading, spacing: 8) {
                    Text("PROJECT TITLE")
                        .font(FigmaOnboardingStyle.labelUppercase)
                        .kerning(0.7)
                    ZStack(alignment: .bottomLeading) {
                        TextField("", text: $title, prompt: Text("Untitled Project").foregroundStyle(FigmaOnboardingStyle.placeholder))
                            .font(FigmaOnboardingStyle.projectTitle32)
                        Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2)
                    }
                    .padding(.top, 8)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                DFFormField(
                    label: "SHORT DESCRIPTION",
                    text: $short,
                    placeholder: "What is this project? What problem\ndoes it solve?",
                    isMultiline: true,
                    fullBorder: true
                )
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 8) {
                    Text("FUNDING GOAL IN USD")
                        .font(FigmaOnboardingStyle.labelUppercase)
                    ZStack(alignment: .bottomLeading) {
                        HStack(alignment: .firstTextBaseline) {
                            Text("$")
                                .font(FigmaOnboardingStyle.projectTitle32)
                            TextField("", text: $funding, prompt: Text("0.00").foregroundStyle(FigmaOnboardingStyle.placeholder))
                                .font(FigmaOnboardingStyle.projectTitle32)
                        }
                        Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2)
                    }
                    .padding(.top, 4)
                    Text("Most projects fund between $500–$3,000")
                        .font(FigmaOnboardingStyle.caption12)
                        .opacity(0.6)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(alignment: .leading, spacing: 16) {
                    Text("WHAT WILL FUNDING COVER")
                        .font(FigmaOnboardingStyle.labelUppercase)
                    FlowChips(
                        options: projectFundingChips,
                        selected: $fundChips,
                        useBlueWhenSelected: true
                    )
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 8)
                DFBlackButton(title: "SUBMIT PROJECT", horizontalPadding: 48) {
                    path.append(.confirmation)
                    appState.setProgressForRoute(.confirmation)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 24)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.project) }
    }

    private var pathTag: some View {
        Text("[ STUDENT PATH ]")
            .font(FigmaOnboardingStyle.pathBadge)
            .textCase(.uppercase)
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
    }
}
