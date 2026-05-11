//
//  ProjectDashboardView.swift — 学生项目主页（Figma MCP 1:1120）
//

import SwiftUI

private struct DashboardTitleLines: View {
    let raw: String
    let size: CGFloat

    private var lines: [String] {
        raw.split(separator: "\n").map(String.init)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line)
                    .font(FigmaOnboardingStyle.newsreaderTitle(size))
                    .tracking(-size * 3.2 / 64)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
            }
        }
    }
}

struct ProjectDashboardView: View {
    @ObservedObject var appState: AppState
    var navigate: (StudentPostRoute) -> Void

    private var sc: StudentDashboardScenario { appState.studentDashboardScenario }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                PostChromeHeader(title: "STUDENT FUND", onProfileTap: { appState.openMainAppProfileTab() })

                VStack(alignment: .leading, spacing: 0) {
                    badgeRow.padding(.bottom, 12)

                    DashboardTitleLines(raw: appState.projectTitle, size: 64)
                        .padding(.top, 4)

                    metaLine
                        .padding(.top, 12)

                    Text("\"\(appState.projectTaglineItalic)\"")
                        .italic()
                        .font(FigmaOnboardingStyle.newsreaderTitle(32))
                        .foregroundStyle(PostOnboardingDesign.quoteItalic)
                        .lineSpacing(10)
                        .padding(.top, 32)

                    fundingSummary
                        .padding(.top, 48)

                    heroImageBand
                        .padding(.top, 52)

                    sectionBacking(title: "YOUR BACKERS") { backersContent }.padding(.top, 80)
                    mentorBlock.padding(.top, 48)
                    messagesBlock.padding(.top, 48)

                    if sc == .fullyFunded {
                        VStack(spacing: 24) {
                            DFBlackButton(title: "Post an update to your backers", horizontalPadding: 48) {
                                navigate(.update)
                            }
                            DFBlackButton(title: "VIEW PAYOUT TIMELINE", horizontalPadding: 48) {
                                navigate(.closedSummary)
                            }
                        }
                        .padding(.top, 48)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)

                Color.clear.frame(height: 80)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }

    private var badgeRow: some View {
        HStack(spacing: 8) {
            switch sc {
            case .emptyJustSubmitted:
                StatusBadgeView(text: "ACTIVE", variant: .activeFilled)
                StatusBadgeView(text: "SEEKING MENTOR", variant: .outlineBlack)

            case .activeWithBackers:
                StatusBadgeView(text: "ACTIVE", variant: .activeFilled)
                StatusBadgeView(text: "SEEKING MENTOR", variant: .outlineBlack)

            case .mentorMatched:
                StatusBadgeView(text: "ACTIVE", variant: .activeFilled)
                StatusBadgeView(text: "MENTOR MATCHED", variant: .outlineBlack)

            case .fullyFunded:
                StatusBadgeView(text: "FUNDED", variant: .outlineBlack)
                if appState.mentorProfile != nil {
                    StatusBadgeView(text: "MENTOR MATCHED", variant: .outlineBlack)
                } else {
                    StatusBadgeView(text: "SEEKING MENTOR", variant: .outlineBlack)
                }
            }
        }
    }

    private var metaLine: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Text(appState.studentFullName.uppercased())
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                Circle().fill(FigmaOnboardingStyle.black).frame(width: 4, height: 4)
                Text(appState.studentSchoolLine.uppercased())
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.6))
            }
            Rectangle()
                .fill(FigmaOnboardingStyle.black)
                .frame(height: 2)
                .padding(.top, 11)
        }
    }

    private var fundingSummary: some View {
        let goal = max(appState.fundingGoalCents, 1)
        let frac = CGFloat(min(1.0, Double(appState.fundingRaisedCents) / Double(goal)))

        return VStack(alignment: .leading, spacing: 24) {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .firstTextBaseline, spacing: 10) {
                        Text(displayRaised)
                            .font(FigmaOnboardingStyle.newsreaderTitle(40))
                            .foregroundStyle(FigmaOnboardingStyle.accent)
                        Text(raisedCaption)
                            .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                            .tracking(0.7)
                            .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.6))
                            .textCase(.uppercase)
                    }
                    Text("GOAL").font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold)).opacity(0.6).tracking(0.7)
                }

                Spacer()

                Text("\(appState.daysLeft) DAYS LEFT")
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                    .multilineTextAlignment(.trailing)
                    .opacity(appState.daysLeft == 0 ? 0 : 1)
            }

            DFProgressFillBar(fractionFilled: sc == .fullyFunded ? 1 : frac)

            HStack(spacing: 80) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(appState.backersCount)").font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    Text("BACKERS").font(FigmaOnboardingStyle.manropeUI(12, weight: .medium)).foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(appState.fundedPercentDisplayed)%").font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    Text("FUNDED").font(FigmaOnboardingStyle.manropeUI(12, weight: .medium)).foregroundStyle(.secondary)
                }
            }
        }
    }

    private var displayRaised: String { formatUSD(appState.fundingRaisedCents) }

    private var raisedCaption: String {
        switch sc {
        case .fullyFunded:
            return "raised of \(formatUSD(appState.fundingGoalCents)) GOAL · Fully funded"
        default:
            return "raised of \(formatUSD(appState.fundingGoalCents))"
        }
    }

    private var heroImageBand: some View {
        Image("PuzzleSeatHero")
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .frame(height: 146)
            .clipped()
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black))
    }

    private func sectionBacking<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(spacing: 0) {
                Text(title)
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2).padding(.top, 10)
                    .frame(width: CGFloat(title.count * 6 + 44), alignment: .leading)
            }

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private var backersContent: some View {
        if sc == .emptyJustSubmitted || appState.backers.isEmpty {
            Text("No backers yet. Your project is live.")
                .font(FigmaOnboardingStyle.body18)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
        } else {
            ForEach(appState.backers) { b in BackerCardView(backer: b) }
        }
    }

    private var mentorBlock: some View {
        sectionBacking(title: appState.mentorProfile != nil ? "YOUR MENTOR" : "MENTOR REQUESTS") {
            VStack(alignment: .leading, spacing: 24) {
                if let m = appState.mentorProfile {
                    MentorCardView(
                        mentor: m,
                        actionTitle: "Message \(m.name.split(separator: " ").first.map(String.init) ?? "mentor")",
                        action: {}
                    )
                } else if let rq = appState.mentorRequest {
                    MentorRequestDecisionCard(rq: rq)
                } else {
                    dashedCapsule(icon: "graduationcap", text: "No mentor requests yet.")
                }
            }
        }
    }

    private func dashedCapsule(icon: String, text: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 29))
                .foregroundStyle(PostOnboardingDesign.dashedPlaceholderIcon)
            Text(text)
                .multilineTextAlignment(.center)
                .font(FigmaOnboardingStyle.body16)
                .foregroundStyle(PostOnboardingDesign.dashedPlaceholderIcon)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 82)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(PostOnboardingDesign.dashedPlaceholderBorder, style: StrokeStyle(lineWidth: 2, dash: [5, 4]))
        )
    }

    private var messagesBlock: some View {
        sectionBacking(title: "MESSAGES FROM BACKERS") {
            if sc != .emptyJustSubmitted, let first = appState.backerMessages.first {
                MessageRowView(message: first)
            } else {
                Text("No messages yet.")
                    .font(FigmaOnboardingStyle.body18)
                    .foregroundStyle(FigmaOnboardingStyle.secondaryText)
            }
        }
    }
}

private struct MentorRequestDecisionCard: View {
    let rq: MentorRequestPresentation

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(rq.mentorName)
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
            Text(rq.background + "\n" + rq.message)
                .font(FigmaOnboardingStyle.body18)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 16) {
                Button("Decline".uppercased()) {}
                    .font(FigmaOnboardingStyle.buttonLabel)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(FigmaOnboardingStyle.black)
                Button("Accept".uppercased()) {}
                    .font(FigmaOnboardingStyle.buttonLabel)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(FigmaOnboardingStyle.accent)
                    .overlay(Rectangle().stroke(Color.black.opacity(0.2)))
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaOnboardingStyle.white)
        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))
    }
}
