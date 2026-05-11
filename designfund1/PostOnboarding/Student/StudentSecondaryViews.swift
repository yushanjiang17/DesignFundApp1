//
//  StudentSecondaryViews.swift — Messages / Profile tab、StudentUpdateView、ProjectClosedView
//

import SwiftUI

struct StudentMessagesListView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                PostChromeHeader(title: "MESSAGES", onProfileTap: { appState.openMainAppProfileTab() })
                Group {
                    if let first = appState.backerMessages.first {
                        MessageRowView(message: first)
                            .padding(FigmaOnboardingStyle.screenHorizontalPadding)
                    } else {
                        Text("No messages yet.")
                            .font(FigmaOnboardingStyle.body18)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                            .padding(FigmaOnboardingStyle.screenHorizontalPadding)
                    }
                }
            }
            Color.clear.frame(height: 88)
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }
}

struct StudentProfileTabView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        ScrollView {
            PostChromeHeader(title: "PROFILE", onProfileTap: { appState.openMainAppProfileTab() })
            VStack(alignment: .leading, spacing: 16) {
                Text(displayName(for: appState.studentFullName))
                    .font(FigmaOnboardingStyle.newsreaderTitle(32))
                Text(appState.studentSchoolLine)
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                Text(multilineCollapsed(appState.projectTitle))
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.bodyAlt)

                Divider().padding(.vertical, 24)

                Button(action: { appState.logoutReturningToOnboarding() }) {
                    Text("LOG OUT")
                        .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                        .tracking(1.4)
                        .textCase(.uppercase)
                        .foregroundStyle(FigmaOnboardingStyle.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .buttonStyle(.plain)
                .background(FigmaOnboardingStyle.black)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(FigmaOnboardingStyle.screenHorizontalPadding)
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }

    private func displayName(for raw: String) -> String {
        raw.lowercased().split(separator: " ").map { $0.prefix(1).uppercased() + $0.dropFirst() }.joined(separator: " ")
    }

    private func multilineCollapsed(_ raw: String) -> String {
        raw.split(whereSeparator: \.isNewline).joined(separator: ", ")
    }
}

struct StudentUpdateView: View {
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    @State private var bodyText = ""
    @State private var posting = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Button { dismiss() } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Back")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                    }
                    .foregroundStyle(FigmaOnboardingStyle.accent)
                }
                .padding(.bottom, 12)

                Text("Share an update")
                    .font(FigmaOnboardingStyle.newsreaderTitle(40))

                Text("Your backers want to know how it's going.")
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)

                ZStack(alignment: .topLeading) {
                    if bodyText.isEmpty {
                        Text("What's happening with your project?")
                            .font(FigmaOnboardingStyle.body18)
                            .foregroundStyle(FigmaOnboardingStyle.placeholderLight)
                            .padding(12)
                    }
                    TextEditor(text: $bodyText)
                        .font(FigmaOnboardingStyle.body18)
                        .scrollContentBackground(.hidden)
                        .frame(minHeight: 200)
                        .padding(4)
                }
                .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))

                DFPrimaryLoadingButton(title: "Post update", isBusy: posting, horizontalPadding: 48) {
                    posting = true
                    try? await Task.sleep(nanoseconds: 600_000_000)
                    appState.postStudentUpdate(body: bodyText)
                    posting = false
                    dismiss()
                }

                Divider().padding(.vertical, 8)

                if appState.studentPastUpdates.isEmpty {
                    Text("No updates yet.")
                        .font(FigmaOnboardingStyle.caption12)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                } else {
                    ForEach(appState.studentPastUpdates) { u in
                        if case let .seeded(title, stamp) = u {
                            HStack {
                                Text(title)
                                    .font(FigmaOnboardingStyle.body16)
                                Spacer()
                                Text(stamp)
                                    .font(FigmaOnboardingStyle.caption12)
                                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                            }
                        }
                    }
                }
            }
            .padding(FigmaOnboardingStyle.screenHorizontalPadding)
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }
}

struct ProjectClosedView: View {
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    var onPostFinal: () -> Void
    var onViewBackers: () -> Void
    @State private var loadingFinal = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                Text("Your project is funded.")
                    .font(FigmaOnboardingStyle.newsreaderTitle(40))

                Text("Funds will be released within 2 business days.")
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)

                VStack(alignment: .leading, spacing: 14) {
                    statPair("TOTAL RAISED", formatUSD(appState.fundingRaisedCents))
                    statPair("BACKERS", "\(appState.backersCount)")
                    statPair("DAYS TO FUND", "\(max(30 - appState.daysLeft, 0))")
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(FigmaOnboardingStyle.white)
                .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))

                DFPrimaryLoadingButton(title: "Post a final update", isBusy: loadingFinal, horizontalPadding: 44) {
                    loadingFinal = true
                    try? await Task.sleep(nanoseconds: 500_000_000)
                    loadingFinal = false
                    dismiss()
                    onPostFinal()
                }

                Button {
                    dismiss()
                    onViewBackers()
                } label: {
                    Text("VIEW YOUR BACKERS")
                        .font(FigmaOnboardingStyle.buttonLabel)
                        .tracking(1.4)
                        .foregroundStyle(FigmaOnboardingStyle.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            .padding(.top, 8)
            Color.clear.frame(height: 80)
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }

    private func statPair(_ k: String, _ v: String) -> some View {
        HStack {
            Text(k)
                .font(FigmaOnboardingStyle.labelUppercase)
            Spacer()
            Text(v)
                .font(FigmaOnboardingStyle.body18)
        }
    }
}
