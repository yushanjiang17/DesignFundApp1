//
//  DesignerDiscoveryFlows.swift — Discover / Backed / Profile 与 funding、mentoring 表单（发布后设计师流程）。
//

import SwiftUI

// MARK: - Discover

struct DiscoveryFeedRootView: View {
    @ObservedObject var appState: AppState
    @State private var filter: FundingFilter = .all
    @State private var sheet: DesignerDiscoverySheet?
    @State private var detailProject: DiscoveryProjectStub?

    private var filteredProjects: [DiscoveryProjectStub] {
        appState.discoveryProjects.filter { filter.matchesProject($0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                PostChromeHeader(title: "DESIGN DISCOVER", onProfileTap: { appState.openMainAppProfileTab() })

                Text("FILTER BY")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                    .tracking(PostOnboardingDesign.filterLabelTrackingPt)
                    .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.55))
                    .padding(.bottom, 12)
                    .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(FundingFilter.allCases) { f in
                            filterChip(text: f.rawValue, selected: filter == f) {
                                filter = f
                            }
                        }
                    }
                    .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                }

                LazyVStack(spacing: 32) {
                    ForEach(filteredProjects) { project in
                        ProjectCardView(
                            project: project,
                            onFund: { sheet = .fund(project) },
                            onMentor: { sheet = .mentorCompose(project) },
                            onNavigateToDetail: { detailProject = project }
                        )
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 32)

                Color.clear.frame(height: 80)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
        .toolbar(.hidden, for: .navigationBar)
        .navigationDestination(item: $detailProject) { project in
            DiscoveryProjectDetailView(project: project, appState: appState)
                .toolbar(.hidden, for: .navigationBar)
        }
        .sheet(item: $sheet) { payload in
            sheetContent(for: payload)
                .presentationDetents([.large])
        }
    }

    @ViewBuilder
    private func sheetContent(for payload: DesignerDiscoverySheet) -> some View {
        switch payload {
        case let .fund(project):
            NavigationStack {
                PaymentFlowView(appState: appState, project: project) {
                    sheet = .fundConfirmed(amount: $0, project: project)
                }
                .toolbar(.hidden, for: .navigationBar)
            }

        case let .fundConfirmed(amount, project):
            PaymentConfirmedView(amountCents: amount, project: project) {
                sheet = nil
            }

        case let .mentorCompose(project):
            NavigationStack {
                MentorRequestView(appState: appState, project: project) {
                    sheet = .mentorAwaiting(project)
                }
                .toolbar(.hidden, for: .navigationBar)
            }

        case let .mentorAwaiting(project):
            MentorAwaitingView(studentFirstName: project.studentName.components(separatedBy: " ").first ?? "them") {
                sheet = nil
            }
        }
    }

    private func filterChip(text: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(text)
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .semibold))
                .kerning(PostOnboardingDesign.filterLabelTrackingPt)
                .foregroundStyle(selected ? FigmaOnboardingStyle.white : FigmaOnboardingStyle.black)
                .padding(.horizontal, 16)
                .padding(.vertical, 11)
                .background(selected ? FigmaOnboardingStyle.black : FigmaOnboardingStyle.white)
                .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Discovery project detail

struct DiscoveryProjectDetailView: View {
    @Environment(\.dismiss) private var dismiss
    let project: DiscoveryProjectStub
    @ObservedObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                detailChromeHeader

                detailHero
                    .frame(maxWidth: .infinity)
                    .frame(height: 240)
                    .clipped()
                    .overlay(alignment: .bottom) {
                        Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2)
                    }

                VStack(alignment: .leading, spacing: 20) {
                    Text(project.schoolAccent)
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(1.2)
                        .foregroundStyle(FigmaOnboardingStyle.accent)

                    Text(project.projectTitle)
                        .font(FigmaOnboardingStyle.newsreaderTitle(36))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("by \(project.studentName)")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(PostOnboardingDesign.tertiaryLabel)

                    Divider()
                        .padding(.vertical, 4)

                    Text("ABOUT")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(1.4)
                        .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.55))

                    Text(project.descriptionOneLine)
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)

                    if let extra = detailSupplementaryCopy {
                        Text(extra)
                            .font(FigmaOnboardingStyle.body18)
                            .foregroundStyle(FigmaOnboardingStyle.secondaryText.opacity(0.95))
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    if let gallery = project.detailGalleryAssetNames, !gallery.isEmpty {
                        Text("PROJECT STORY")
                            .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                            .tracking(1.4)
                            .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.55))
                            .padding(.top, 8)

                        VStack(spacing: 16) {
                            ForEach(gallery, id: \.self) { assetName in
                                Image(assetName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: .infinity)
                                    .overlay(Rectangle().stroke(FigmaOnboardingStyle.black.opacity(0.12), lineWidth: 1))
                            }
                        }
                        .padding(.top, 4)
                    }
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)

                Color.clear.frame(height: 80)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var detailSupplementaryCopy: String? {
        switch project.id {
        case "p1":
            return "A playful campus seating board game inspired for effortless relaxation."
        default:
            return nil
        }
    }

    private var detailChromeHeader: some View {
        VStack(spacing: 0) {
            ZStack {
                HStack(spacing: 16) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.9))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Back")

                    Text("PROJECT")
                        .font(FigmaOnboardingStyle.manropeUI(16, weight: .bold))
                        .kerning(1.6)
                        .textCase(.uppercase)
                        .foregroundStyle(FigmaOnboardingStyle.accent)

                    Spacer()
                }

                HStack {
                    Spacer()
                    Button {
                        appState.openMainAppProfileTab()
                    } label: {
                        Image(systemName: "person.circle")
                            .font(.system(size: 20))
                            .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.85))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Profile")
                }
            }
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            .frame(height: 64)
            .background(FigmaOnboardingStyle.white)

            Rectangle()
                .fill(FigmaOnboardingStyle.black)
                .frame(height: 2)
        }
    }

    @ViewBuilder
    private var detailHero: some View {
        Group {
            if let asset = project.heroImageAssetName, !asset.isEmpty {
                Image(asset)
                    .resizable()
                    .scaledToFill()
            } else if let urlStr = project.heroImageURL, let u = URL(string: urlStr) {
                AsyncImage(url: u) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFill()
                    default:
                        PostOnboardingDesign.avatarBackground
                    }
                }
            } else {
                PostOnboardingDesign.avatarBackground
            }
        }
    }
}

// MARK: - Backed tab

struct DesignerBackedTabView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                PostChromeHeader(title: "YOUR BACKINGS", onProfileTap: { appState.openMainAppProfileTab() })

                if appState.designerBackingRecords.isEmpty {
                    Text("Projects you fund or mentor appear here.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                        .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                        .padding(.top, 40)
                } else {
                    LazyVStack(spacing: 20) {
                        ForEach(appState.designerBackingRecords) { row in
                            backingRow(record: row)
                        }
                    }
                    .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                    .padding(.top, 28)
                }

                Color.clear.frame(height: 80)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
        .toolbar(.hidden, for: .navigationBar)
    }

    private func backingRow(record: DesignerBackingRecord) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(record.projectTitle.uppercased())
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                .tracking(0.7)
            Text(record.studentName + " · " + record.school)
                .font(FigmaOnboardingStyle.manropeUI(12))
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
            HStack {
                Text(formatUSD(record.amountCents))
                    .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    .foregroundStyle(FigmaOnboardingStyle.accent)
                Spacer()
                if record.isMentor {
                    StatusBadgeView(text: "MENTORING", variant: .outlineBlack)
                } else if record.isFunded {
                    Text("FULLY FUNDED")
                        .font(FigmaOnboardingStyle.manropeUI(10, weight: .bold))
                        .foregroundStyle(PostOnboardingDesign.fundedGreen)
                }
            }
            .padding(.top, 4)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaOnboardingStyle.white)
        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
    }
}

// MARK: - Profile tab

struct DesignerProfileView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                PostChromeHeader(title: "PROFILE", onProfileTap: { appState.openMainAppProfileTab() })

                VStack(alignment: .leading, spacing: 16) {
                    Text(appState.designerDisplayLine.uppercased())
                        .font(FigmaOnboardingStyle.newsreaderTitle(40))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text(appState.designerTitle + " · " + appState.designerCompany)
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                    Text("\"Supporting student-led design through mentorship and selective funding.\"")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(PostOnboardingDesign.tertiaryLabel)
                        .italic()
                        .padding(.top, 8)

                    Divider().padding(.vertical, 24)

                    Text("SETTINGS")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(1.4)
                        .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.55))
                    Text("Verification, payout, and notifications are managed outside this demo.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)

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
                    .padding(.top, 24)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.top, 32)

                Color.clear.frame(height: 80)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
        .toolbar(.hidden, for: .navigationBar)
    }
}

// MARK: - Payment flow

struct PaymentFlowView: View {
    @ObservedObject var appState: AppState
    let project: DiscoveryProjectStub
    /// 支付完成并成功写入 AppState 后回调（金额单位：美分）。
    var onCommitted: (_ cents: Int) -> Void

    @State private var amountCents: Int = 5_000
    private let tiers: [Int] = [2_500, 5_000, 10_000, 25_000]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                PostChromeHeader(title: "CONTRIBUTION", onProfileTap: { appState.openMainAppProfileTab() })

                VStack(alignment: .leading, spacing: 24) {
                    Text(project.projectTitle)
                        .font(FigmaOnboardingStyle.newsreaderTitle(28))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                    Text(project.descriptionOneLine)
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)

                    Text(formatUSD(amountCents))
                        .font(FigmaOnboardingStyle.newsreaderTitle(40))
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                        .padding(.top, 16)

                    Text("QUICK AMOUNT")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(PostOnboardingDesign.filterLabelTrackingPt)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(tiers, id: \.self) { cents in
                            tierButton(title: formatUSD(cents), on: cents == amountCents) {
                                amountCents = cents
                            }
                        }
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.bottom, 32)

                DFPrimaryLoadingButton(title: "CONFIRM PAYMENT", isBusy: false, horizontalPadding: 32) {
                    await MainActor.run {
                        appState.recordDesignerContribution(project: project, cents: amountCents)
                        onCommitted(amountCents)
                    }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            }
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }

    private func tierButton(title: String, on: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                .foregroundStyle(on ? FigmaOnboardingStyle.white : FigmaOnboardingStyle.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(on ? FigmaOnboardingStyle.black : FigmaOnboardingStyle.white)
                .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 2))
        }
        .buttonStyle(.plain)
    }
}

struct PaymentConfirmedView: View {
    let amountCents: Int
    let project: DiscoveryProjectStub
    var onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 52))
                .foregroundStyle(PostOnboardingDesign.fundedGreen)
            Text("CONTRIBUTION RECEIVED")
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .bold))
                .tracking(PostOnboardingDesign.filterLabelTrackingPt)
                .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.6))
            Text(formatUSD(amountCents))
                .font(FigmaOnboardingStyle.newsreaderTitle(40))

            Text(project.studentName.uppercased() + " HAS BEEN UPDATED ABOUT YOUR SUPPORT.")
                .multilineTextAlignment(.center)
                .font(FigmaOnboardingStyle.body18)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                .padding(.horizontal, 24)

            DFPrimaryLoadingButton(title: "CLOSE", isBusy: false, horizontalPadding: 48) {
                await MainActor.run { onDismiss() }
            }
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
        }
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(FigmaOnboardingStyle.screenBackground)
    }
}

struct MentorRequestView: View {
    @ObservedObject var appState: AppState
    let project: DiscoveryProjectStub
    var onSubmit: () -> Void

    @State private var message = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                PostChromeHeader(title: "OFFER TO MENTOR", onProfileTap: { appState.openMainAppProfileTab() })

                VStack(alignment: .leading, spacing: 12) {
                    Text(project.studentName.uppercased())
                        .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                    Text(project.projectTitle)
                        .font(FigmaOnboardingStyle.newsreaderTitle(32))
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)

                    Text("Share how you’d like to mentor (scope, cadence, or areas of critique).".uppercased())
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .bold))
                        .tracking(PostOnboardingDesign.filterLabelTrackingPt)
                        .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.55))
                        .padding(.top, 16)

                    TextEditor(text: $message)
                        .scrollContentBackground(.hidden)
                        .padding(14)
                        .frame(minHeight: 160)
                        .font(FigmaOnboardingStyle.manropeUI(15))
                        .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)

                DFPrimaryLoadingButton(title: "SEND OFFER", isBusy: message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, horizontalPadding: 40) {
                    await MainActor.run { onSubmit() }
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            }
            .padding(.bottom, 32)
        }
        .background(FigmaOnboardingStyle.screenBackground)
    }
}

struct MentorAwaitingView: View {
    let studentFirstName: String
    var onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "paperplane.fill")
                .font(.system(size: 46))
                .foregroundStyle(FigmaOnboardingStyle.accent)

            Text("OFFER SUBMITTED")
                .font(FigmaOnboardingStyle.manropeUI(14, weight: .bold))
                .tracking(PostOnboardingDesign.filterLabelTrackingPt)
                .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.6))

            Text("We’ll notify \(studentFirstName) when they’ve reviewed your offer.")
                .multilineTextAlignment(.center)
                .font(FigmaOnboardingStyle.body18)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                .padding(.horizontal, 28)

            DFPrimaryLoadingButton(title: "RETURN TO FEED", isBusy: false, horizontalPadding: 40) {
                await MainActor.run { onDismiss() }
            }
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
        }
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(FigmaOnboardingStyle.screenBackground)
    }
}

// MARK: - Sheet payloads

private enum DesignerDiscoverySheet: Identifiable {
    case fund(DiscoveryProjectStub)
    case fundConfirmed(amount: Int, project: DiscoveryProjectStub)
    case mentorCompose(DiscoveryProjectStub)
    case mentorAwaiting(DiscoveryProjectStub)

    var id: String {
        switch self {
        case let .fund(p): return "fund-\(p.id)"
        case let .fundConfirmed(a, p): return "dfc-\(p.id)-\(a)"
        case let .mentorCompose(p): return "mnt-\(p.id)"
        case let .mentorAwaiting(p): return "mntw-\(p.id)"
        }
    }
}
