//
//  PostComponents.swift — 发布后共享组件（与 Figma 节点规范一致）。
//

import SwiftUI

// MARK: - StatusBadgeView

enum StatusBadgeVariant {
    case activeFilled
    case outlineBlack

    var background: Color {
        switch self {
        case .activeFilled: FigmaOnboardingStyle.accent
        case .outlineBlack: FigmaOnboardingStyle.white
        }
    }

    var border: Color? {
        switch self {
        case .activeFilled: FigmaOnboardingStyle.black
        case .outlineBlack: FigmaOnboardingStyle.black
        }
    }

    var foreground: Color {
        switch self {
        case .activeFilled: FigmaOnboardingStyle.white
        case .outlineBlack: FigmaOnboardingStyle.black
        }
    }

    var lineWidth: CGFloat {
        switch self {
        case .activeFilled: 1
        case .outlineBlack: 1
        }
    }
}

struct StatusBadgeView: View {
    let text: String
    let variant: StatusBadgeVariant

    var body: some View {
        Text(text.uppercased())
            .font(FigmaOnboardingStyle.manropeUI(16, weight: .regular))
            .kerning(0.8)
            .textCase(.uppercase)
            .foregroundStyle(variant.foreground)
            .padding(.horizontal, 13)
            .padding(.vertical, 5)
            .background(variant.background)
            .overlay {
                Rectangle()
                    .stroke(variant.border ?? .clear, lineWidth: variant.lineWidth)
            }
    }
}

// MARK: - ProgressBarView（Figma Dashboard / Discovery — 填充条 4pt）

struct DFProgressFillBar: View {
    var fractionFilled: CGFloat
    var trackColor: Color = FigmaOnboardingStyle.progressTrackAlt

    private var capped: CGFloat { min(1, max(0, fractionFilled)) }

    var body: some View {
        ZStack(alignment: .leading) {
            Rectangle()
                .fill(trackColor)
            GeometryReader { g in
                Rectangle()
                    .fill(FigmaOnboardingStyle.accent)
                    .frame(width: g.size.width * capped)
            }
        }
        .frame(height: PostOnboardingDesign.progressBarHeightThick)
        .clipShape(Rectangle())
    }
}

func formatUSD(_ cents: Int) -> String {
    let dollars = Decimal(cents) / 100
    let nf = NumberFormatter()
    nf.numberStyle = .currency
    nf.currencyCode = "USD"
    nf.maximumFractionDigits = 0
    return nf.string(from: dollars as NSNumber) ?? "$0"
}

// MARK: - BackerCardView

struct BackerCardView: View {
    let backer: BackerPresentation

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            RoundedRectangle(cornerRadius: 0)
                .fill(PostOnboardingDesign.avatarBackground)
                .frame(width: 48, height: 48)
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: 14))
                        .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(backer.name)
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                    .textCase(.uppercase)

                Text("\(backer.jobTitle)" + (!backer.company.isEmpty ? " AT \(backer.company)" : ""))
                    .font(FigmaOnboardingStyle.manropeUI(12))
                    .textCase(.uppercase)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.6))
            }

            Spacer(minLength: 8)

            Text(backer.supportLabel.uppercased())
                .font(FigmaOnboardingStyle.manropeUI(10, weight: .bold))
                .foregroundStyle(FigmaOnboardingStyle.accent)
        }
        .padding(25)
        .frame(maxWidth: .infinity)
        .background(FigmaOnboardingStyle.white)
        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
    }
}

// MARK: - MentorCardView

struct MentorCardView: View {
    let mentor: MentorProfilePresentation
    var actionTitle: String?
    var action: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(mentor.name)
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                .tracking(0.7)
                .textCase(.uppercase)
            Text("\(mentor.title) · \(mentor.company)")
                .font(FigmaOnboardingStyle.manropeUI(12))
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
            Text(mentor.discipline.uppercased() + " · " + mentor.school.uppercased())
                .font(FigmaOnboardingStyle.manropeUI(12))
                .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.7))

            if let actionTitle, let action {
                Button(action: action) {
                    Text(actionTitle.uppercased())
                        .font(FigmaOnboardingStyle.buttonLabel)
                        .kerning(1.4)
                        .foregroundStyle(FigmaOnboardingStyle.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .buttonStyle(.plain)
                .background(FigmaOnboardingStyle.black)
                .padding(.top, 8)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaOnboardingStyle.white)
        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
    }
}

// MARK: - MessageRowView

struct MessageRowView: View {
    let message: BackerMessagePresentation

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack {
                Text(message.backerName)
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(0.7)
                    .textCase(.uppercase)

                Text(message.roleSnippet.uppercased())
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .foregroundStyle(message.roleSnippet.isEmpty ? .clear : FigmaOnboardingStyle.secondaryText.opacity(0.6))

                Spacer()

                Text(message.timestampLabel)
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .foregroundStyle(FigmaOnboardingStyle.black.opacity(0.4))

                Image(systemName: "checkmark.seal.fill")
                    .foregroundStyle(FigmaOnboardingStyle.accent)
                    .font(.system(size: 14))
            }

            Text(message.body.trimmingCharacters(in: CharacterSet(charactersIn: "\"“”")))
                .font(FigmaOnboardingStyle.body18)
                .foregroundStyle(FigmaOnboardingStyle.primaryText)
                .fixedSize(horizontal: false, vertical: true)

            Divider()
                .foregroundStyle(PostOnboardingDesign.replyFieldTopBorder)

            replyPlaceholder
        }
        .padding(49)
        .frame(maxWidth: .infinity)
        .background(FigmaOnboardingStyle.white)
        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
    }

    private var replyPlaceholder: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("WRITE A REPLY")
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                .textCase(.uppercase)

            ZStack(alignment: .bottomTrailing) {
                TextField("", text: .constant(""), prompt: Text("THANK YOU \(message.backerName.components(separatedBy: " ").first ?? ""), I AM CURRENTLY...")
                        .foregroundStyle(FigmaOnboardingStyle.placeholderLight))
                    .padding(18)
                    .font(FigmaOnboardingStyle.manropeUI(16))

                Image(systemName: "arrow.turn.up.right")
                    .foregroundStyle(FigmaOnboardingStyle.accent)
                    .padding(.trailing, 8)
                    .padding(.bottom, 8)
            }
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
        }
        .padding(.top, 48)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(PostOnboardingDesign.replyFieldTopBorder)
                .frame(height: 1)
        }
    }
}

// MARK: - ProjectCardView

struct ProjectCardView: View {
    let project: DiscoveryProjectStub
    var onFund: () -> Void
    var onMentor: () -> Void
    /// 点按卡片主体（封面 + 标题 + 筹款条）打开详情。
    var onNavigateToDetail: (() -> Void)?

    init(project: DiscoveryProjectStub, onFund: @escaping () -> Void, onMentor: @escaping () -> Void, onNavigateToDetail: (() -> Void)? = nil) {
        self.project = project
        self.onFund = onFund
        self.onMentor = onMentor
        self.onNavigateToDetail = onNavigateToDetail
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            heroBanner

            VStack(alignment: .leading, spacing: 24) {
                cardHeadlineAndFundingInteractive

                fundAndMentorButtons
                    .padding(.top, 8)
            }
            .padding(24)
        }
        .background(FigmaOnboardingStyle.white)
        .overlay(
            Rectangle()
                .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
        )
    }

    private var heroBanner: some View {
        Group {
            if let asset = project.heroImageAssetName, !asset.isEmpty {
                Image(asset)
                    .resizable()
                    .scaledToFill()
            } else if let urlStr = project.heroImageURL, let u = URL(string: urlStr) {
                AsyncImage(url: u) { phase in
                    switch phase {
                    case .success(let i):
                        i.resizable().scaledToFill()
                    default:
                        PostOnboardingDesign.avatarBackground
                    }
                }
            } else {
                PostOnboardingDesign.avatarBackground
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 188)
        .clipped()
        .overlay(alignment: .bottom) {
            Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onNavigateToDetail?()
        }
    }

    @ViewBuilder
    private var cardHeadlineAndFundingInteractive: some View {
        Group {
            if let onNavigateToDetail {
                Button(action: onNavigateToDetail) {
                    headlineAndFundingColumns
                        .multilineTextAlignment(.leading)
                }
                .buttonStyle(.plain)
            } else {
                headlineAndFundingColumns
            }
        }
    }

    private var headlineAndFundingColumns: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(project.schoolAccent)
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(1.2)
                        .foregroundStyle(FigmaOnboardingStyle.accent)

                    Text(project.projectTitle)
                        .font(FigmaOnboardingStyle.newsreaderTitle(32))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("by \(project.studentName)")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                }

                discoveryProjectRibbonBadge(for: project)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("\(formatUSD(project.raisedInCents)) RAISED")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                        .textCase(.uppercase)
                    Spacer()
                    Text("GOAL: \(formatUSD(project.goalInCents))")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                        .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                        .textCase(.uppercase)
                }

                DFProgressFillBar(fractionFilled: CGFloat(project.raisedInCents) / CGFloat(max(project.goalInCents, 1)))
                    .frame(maxWidth: .infinity)

                Text("\(project.backers) BACKERS SUPPORTING THIS VISION")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                    .textCase(.uppercase)
            }
        }
    }

    private var fundAndMentorButtons: some View {
        VStack(spacing: 12) {
            Button(action: onFund) {
                Text("FUND THIS PROJECT")
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .kerning(1.4)
                    .textCase(.uppercase)
                    .foregroundStyle(FigmaOnboardingStyle.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .buttonStyle(.plain)
            .background(FigmaOnboardingStyle.black)

            mentorButtonArea
        }
    }

    /// Figma 「NEW / PROJECT」或右侧「[ MENTOR ]」
    @ViewBuilder
    private func discoveryProjectRibbonBadge(for project: DiscoveryProjectStub) -> some View {
        let bt = project.badgeText.uppercased()
        if bt == "NEW PROJECT" {
            VStack(alignment: .leading, spacing: 0) {
                Text("NEW")
                Text("PROJECT")
            }
            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
            .textCase(.uppercase)
            .padding(.leading, 9)
            .padding(.trailing, 12)
            .padding(.vertical, 5)
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
        } else if bt.contains("MENTOR") {
            Text("[ \(project.badgeText.uppercased()) ]")
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                .foregroundStyle(FigmaOnboardingStyle.accent)
                .fixedSize()
        } else {
            StatusBadgeView(text: project.badgeText, variant: .outlineBlack)
        }
    }

    @ViewBuilder
    private var mentorButtonArea: some View {
        if project.mentorMatched {
            HStack(spacing: 11) {
                Image(systemName: "checkmark")
                    .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                Text("MENTOR MATCHED")
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(1.4)
                    .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 17)
            .overlay(Rectangle().stroke(PostOnboardingDesign.tertiaryLabel, lineWidth: 1))
        } else {
            Button(action: onMentor) {
                Text("OFFER TO MENTOR")
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .tracking(1.4)
                    .foregroundStyle(FigmaOnboardingStyle.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 17)
            }
            .buttonStyle(.plain)
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
        }
    }
}

struct DFPrimaryLoadingButton: View {
    let title: String
    let isBusy: Bool
    let horizontalPadding: CGFloat
    let action: () async -> Void

    @State private var running = false

    var body: some View {
        Button {
            Task {
                running = true
                await action()
                running = false
            }
        } label: {
            ZStack {
                Text(title.uppercased())
                    .font(FigmaOnboardingStyle.buttonLabel)
                    .opacity(running ? 0 : 1)
                if running {
                    ProgressView()
                        .tint(FigmaOnboardingStyle.white)
                }
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, 24)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
        .background(FigmaOnboardingStyle.black)
        .foregroundStyle(FigmaOnboardingStyle.white)
        .disabled(running || isBusy)
    }
}
