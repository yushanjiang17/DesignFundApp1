//
//  RoleSelectionView.swift
//  designfund1 — 选择学生/设计师身份。
//

import SwiftUI

struct RoleSelectionView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 16) {
                    Text("I am a…")
                        .font(FigmaOnboardingStyle.title40)
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Rectangle()
                        .fill(FigmaOnboardingStyle.black)
                        .frame(width: 64, height: 4)
                }
                .padding(.top, 80)
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                VStack(spacing: 24) {
                    DFRoleSelectionCard(
                        imageURL: FigmaMCPImageURLs.designStudent,
                        title: "DESIGN STUDENT",
                        bodyLines: [
                            "I'm enrolled at an art or design school",
                            "and want to fund my project."
                        ]
                    ) {
                        appState.selectedRole = .student
                        path = [.roleSelection, .signup]
                        appState.setProgressForRoute(.signup)
                    }
                    DFRoleSelectionCard(
                        imageURL: FigmaMCPImageURLs.designer,
                        title: "DESIGNER",
                        bodyLines: [
                            "I'm a working designer and want to fund",
                            "or mentor student projects."
                        ]
                    ) {
                        appState.selectedRole = .designer
                        path = [.roleSelection, .verify]
                        appState.setProgressForRoute(.verify)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 24)
                noteSection
                    .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                    .padding(.top, 80)
                    .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(14, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.roleSelection) }
    }

    private var noteSection: some View {
        HStack(alignment: .top, spacing: 12) {
            Text("[\nNOTE\n]")
                .font(FigmaOnboardingStyle.manropeUI(10, weight: .bold))
                .kerning(1)
                .foregroundStyle(FigmaOnboardingStyle.accent)
            Text("Mentors go through a verification\nprocess to maintain the institutional\nquality of the DESIGNFUND network.")
                .font(FigmaOnboardingStyle.body16)
                .foregroundStyle(FigmaOnboardingStyle.bodyAlt)
        }
        .padding(.top, 13)
        .overlay(alignment: .top) { Rectangle().fill(FigmaOnboardingStyle.borderRow).frame(height: 1) }
    }
}
