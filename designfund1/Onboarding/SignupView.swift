//
//  SignupView.swift
//  designfund1 — 学生用 .edu 注册。
//

import SwiftUI

struct SignupView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var eduError: String?

    var body: some View {
        OnboardingScreenLayout(
            header: { OnboardingTopBar() },
            content: {
                VStack(alignment: .leading, spacing: 24) {
                    pathBadge
                    progress
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Sign up with your")
                        Text("school email")
                    }
                    .font(FigmaOnboardingStyle.title40)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text("We use your .edu address to verify\nyou're currently enrolled.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                .padding(.horizontal, 40)
                .padding(.top, 24)
                HardShadowCard {
                    VStack(alignment: .leading, spacing: 23) {
                        fieldBlock
                        DFFormField(
                            label: "PASSWORD",
                            text: $password,
                            placeholder: "••••••••",
                            fullBorder: true
                        )
                        DFBlackButton(
                            title: "SEND\nVERIFICATION\nEMAIL",
                            isEnabled: EduEmailValidator.isValidEduEmail(email)
                        ) {
                            continueAction()
                        }
                        legal
                    }
                    .padding(.top, 49)
                    .padding(.bottom, 66)
                    .padding(.horizontal, 50)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 32)
            },
            logoSize: FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
        )
        .onAppear { appState.setProgressForRoute(.signup) }
    }

    private var pathBadge: some View {
        Text("[ STUDENT PATH ]")
            .font(FigmaOnboardingStyle.pathBadge)
            .kerning(0.7)
            .textCase(.uppercase)
            .foregroundStyle(FigmaOnboardingStyle.primaryText)
            .padding(.horizontal, 18)
            .padding(.vertical, 6)
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))
    }

    private var progress: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 0) {
                Text("STEP 1 OF 3")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                    .foregroundStyle(FigmaOnboardingStyle.stepBlue)
                Text(" — VERIFY")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
            }
            ProgressLineBar(
                filledFraction: 1.0 / 3.0,
                track: FigmaOnboardingStyle.progressTrack,
                fill: FigmaOnboardingStyle.accent
            )
        }
    }

    private var fieldBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("SCHOOL EMAIL")
                .font(FigmaOnboardingStyle.labelUppercase)
                .kerning(0.7)
                .textCase(.uppercase)
            ZStack(alignment: .topLeading) {
                TextField("", text: $email, prompt: Text("yourname@risd.edu").foregroundStyle(FigmaOnboardingStyle.placeholder))
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .font(FigmaOnboardingStyle.body18)
                    .padding(.horizontal, 13)
                    .padding(.vertical, 15)
                VStack {
                    Spacer()
                    Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2)
                }
            }
            .overlay { RoundedRectangle(cornerRadius: 0).stroke(FigmaOnboardingStyle.black, lineWidth: 1) }
            if let eduError {
                Text(eduError)
                    .font(FigmaOnboardingStyle.caption12)
                    .foregroundStyle(FigmaOnboardingStyle.errorText)
            }
            Text("Must be an active .edu address.\nAlumni emails are not accepted.")
                .font(FigmaOnboardingStyle.caption12)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
        }
        .onChange(of: email) { _, v in
            if !v.isEmpty, !EduEmailValidator.isValidEduEmail(v) {
                eduError = "Please use a .edu email address."
            } else {
                eduError = nil
            }
        }
    }

    private var legal: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Rectangle().fill(FigmaOnboardingStyle.legalDivider).frame(height: 1)
                Text("LEGAL")
                    .font(FigmaOnboardingStyle.caption12)
                    .foregroundStyle(FigmaOnboardingStyle.legalLabel)
                Rectangle().fill(FigmaOnboardingStyle.legalDivider).frame(height: 1)
            }
            Text("By continuing, you agree to\nDESIGNFUND's Institutional Terms of\nService and Privacy Policy.\nInstitutional access is granted upon\nsuccessful domain verification.")
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
        }
    }

    private func continueAction() {
        guard EduEmailValidator.isValidEduEmail(email) else {
            eduError = "Please use a .edu email address."
            return
        }
        eduError = nil
        path.append(.profile)
        appState.setProgressForRoute(.profile)
    }
}
