//
//  LandingView.swift
//  designfund1
//  落地页：与营销截屏一致（顶栏 + Hero + CTA）；展开说明与示例项目见 HELP。
//

import SwiftUI

struct LandingView: View {
    @Binding var path: [OnboardingRoute]
    @ObservedObject var appState: AppState
    @State private var showHelp = false

    var body: some View {
        OnboardingScreenLayout(
            header: { LandingTopBar(onHelp: { showHelp = true }) },
            content: {
                VStack(alignment: .leading, spacing: 0) {
                    landingHeadline
                        .padding(.top, 24)

                    Text("DesignFund is a community built for design students — funded and mentored by working designers who've been where you are.")
                        .font(FigmaOnboardingStyle.body18)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, 23)

                    DFBlackButton(title: "GET STARTED", horizontalPadding: 80) {
                        path.append(.roleSelection)
                    }
                    .padding(.top, 32)
                }
                .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
                .padding(.bottom, 40)
            },
            showBottomBar: false
        )
        .onAppear { appState.setProgressForRoute(.landing) }
        .sheet(isPresented: $showHelp) {
            LandingHelpSheet()
        }
    }

    /// 与截屏一致：一句衬线主标题，「get it.」为斜体。
    private var landingHeadline: some View {
        (Text("Where design students get funded by designers who ")
            + Text("get it.").italic())
            .font(FigmaOnboardingStyle.heroTitle)
            .kerning(-1.28)
            .lineSpacing(6)
            .foregroundStyle(FigmaOnboardingStyle.primaryText)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - HELP：原落地页上的营销补充与示例项目

private struct LandingHelpSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LandingHelpDetailContent()
            }
            .background(FigmaOnboardingStyle.screenBackground)
            .navigationTitle("Help")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .font(FigmaOnboardingStyle.manropeUI(14, weight: .semibold))
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                }
            }
        }
    }
}

private struct LandingHelpDetailContent: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("More about DesignFund")
                .font(FigmaOnboardingStyle.newsreaderTitle(28))
                .foregroundStyle(FigmaOnboardingStyle.primaryText)
                .padding(.bottom, 16)

            Text("The sections below were on the previous landing layout: platform positioning, a sample project card, and example projects.")
                .font(FigmaOnboardingStyle.body16)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                .padding(.bottom, 28)

            helpBento
                .padding(.bottom, 40)

            helpSampleProjectCard
                .padding(.bottom, 40)

            helpCurrentProjects
                .padding(.bottom, 32)
        }
        .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
        .padding(.top, 8)
    }

    private var helpBento: some View {
        VStack(alignment: .leading, spacing: 24) {
            bentoBlock(num: "01", title1: "Institutional", title2: "Authority", body: "A rigorous platform for emerging talent to\nshowcase their vision to the industry elite.")
            bentoBlock(num: "02", title1: "Creative Potential", title2: nil, body: "Financial support coupled with direct\nmentorship from verified industry\nprofessionals.")
            bentoBlock(num: "03", title1: "Direct Mentorship", title2: nil, body: "Beyond capital: access the lived\nexperience of designers who have defined\nthe field.")
        }
        .padding(.leading, 25)
        .padding(.vertical, 11)
        .overlay(alignment: .leading) { Rectangle().fill(FigmaOnboardingStyle.black).frame(width: 1) }
        .overlay(alignment: .top) { Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2) }
    }

    private func bentoBlock(num: String, title1: String, title2: String?, body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("[ \(num) ]")
                .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
            VStack(alignment: .leading, spacing: 0) {
                Text(title1)
                if let t2 = title2 { Text(t2) }
            }
            .font(FigmaOnboardingStyle.statHeading)
            .foregroundStyle(FigmaOnboardingStyle.primaryText)
            Text(.init(body))
                .font(FigmaOnboardingStyle.body16)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
        }
    }

    private var helpSampleProjectCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topLeading) {
                Image("PuzzleSeatHero")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .aspectRatio(3 / 4, contentMode: .fit)
                    .clipped()
                    .overlay { Color.white.opacity(0.12) }
            }
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
            VStack(alignment: .leading, spacing: 4) {
                Text("[ PUZZLE SEAT PROTOTYPE ]")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .foregroundStyle(FigmaOnboardingStyle.black)
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(FigmaOnboardingStyle.progressTrack)
                    Rectangle()
                        .fill(FigmaOnboardingStyle.accent)
                        .frame(maxWidth: .infinity)
                        .scaleEffect(x: 0.65, y: 1, anchor: .leading)
                }
                .frame(height: 2)
                HStack {
                    Text("65% FUNDED")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                    Spacer()
                    Text("12 DAYS LEFT")
                        .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                        .opacity(0.6)
                }
            }
            .padding(10)
        }
        .background(FigmaOnboardingStyle.white)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
        )
    }

    private var helpCurrentProjects: some View {
        VStack(alignment: .leading, spacing: 48) {
            HStack(alignment: .bottom) {
                Text("CURRENT\nPROJECTS")
                    .font(FigmaOnboardingStyle.newsreaderTitle(40))
                    .textCase(.uppercase)
                    .kerning(-2)
                Spacer()
                VStack(alignment: .trailing) {
                    Text("VIEW\nSYLLABUS")
                }
                .font(FigmaOnboardingStyle.body14Semibold)
                .foregroundStyle(FigmaOnboardingStyle.accent)
            }
            .padding(.bottom, 26)
            .overlay(alignment: .bottom) { Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2) }
            projectRow(
                thumbnail: .asset("PuzzleSeatHero"),
                tag: "[ NEW PROJECT ]",
                title1: "Puzzle", title2: "Seat", cat: "USC IYA",
                blurb: "Adaptive outdoor seating for campus life—relaxation, playful interaction, and multi‑posture support.",
                fund: ("$840", "$1,200")
            )
            projectRow(
                thumbnail: .remote(FigmaMCPImageURLs.physicalComputing),
                tag: nil,
                title1: "Haptic Weave", title2: nil, cat: "INDUSTRIAL",
                blurb: "Designing tactile feedback systems for\nneurodivergent learning environments.",
                fund: ("$8,900", "$12,500")
            )
        }
        .overlay(alignment: .top) { Rectangle().fill(FigmaOnboardingStyle.black).frame(height: 2) }
    }

    private enum HelpProjectThumbnail {
        case remote(String)
        case asset(String)
    }

    private func projectRow(
        thumbnail: HelpProjectThumbnail,
        tag: String?,
        title1: String, title2: String?,
        cat: String,
        blurb: String,
        fund: (String, String)
    ) -> some View {
        VStack(alignment: .leading, spacing: 24) {
            ZStack(alignment: .topTrailing) {
                Group {
                    switch thumbnail {
                    case let .asset(name):
                        Image(name)
                            .resizable()
                            .scaledToFill()
                    case let .remote(urlStr):
                        AsyncImage(url: URL(string: urlStr)) { p in
                            if case .success(let i) = p { i.resizable().scaledToFill() }
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 190)
                .clipped()
                if let tag {
                    Text(tag)
                        .font(FigmaOnboardingStyle.body16)
                        .foregroundStyle(FigmaOnboardingStyle.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(FigmaOnboardingStyle.black)
                }
            }
            .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(title1)
                    if let t2 = title2 { Text(t2) }
                }
                .font(FigmaOnboardingStyle.statHeading)
                Spacer()
                Text(cat)
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .textCase(.uppercase)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
            }
            Text(.init(blurb))
                .font(FigmaOnboardingStyle.body16)
                .foregroundStyle(FigmaOnboardingStyle.secondaryText)
            HStack(alignment: .firstTextBaseline) {
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(fund.0)
                        .font(FigmaOnboardingStyle.body14Semibold)
                    Text(" OF \(fund.1)")
                        .font(FigmaOnboardingStyle.body14)
                        .foregroundStyle(FigmaOnboardingStyle.secondaryText)
                }
                Spacer()
                Text("PLEDGE")
                    .font(FigmaOnboardingStyle.manropeUI(12, weight: .medium))
                    .textCase(.uppercase)
                    .padding(.horizontal, 25)
                    .padding(.vertical, 4)
                    .overlay(Rectangle().stroke(FigmaOnboardingStyle.black, lineWidth: 1))
            }
        }
    }
}
