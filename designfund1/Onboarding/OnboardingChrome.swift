//
//  OnboardingChrome.swift
//  designfund1
//  顶栏与底栏；中间区域在 OnboardingScreenLayout 内滚动。
//

import SwiftUI

// MARK: - 固定头尾 + 中间滚动
struct OnboardingScreenLayout<Header: View, Content: View>: View {
    @ViewBuilder var header: () -> Header
    @ViewBuilder var content: () -> Content
    var footnoteSize: Font = FigmaOnboardingStyle.footnote10
    var logoSize: Font = FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
    var showBottomBar: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header()
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    content()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            if showBottomBar {
                OnboardingFooter(footnoteSize: footnoteSize, logoSize: logoSize)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .clipped()
        .background(FigmaOnboardingStyle.screenBackground.ignoresSafeArea(edges: .bottom))
        // 全 onboarding 用自定义顶栏；隐藏系统侧返回，避免与 OnboardingTopBar 重复
        .navigationBarBackButtonHidden(true)
    }
}

struct LandingTopBar: View {
    /// 与底页「多余内容」入口；落地页主屏仅保留 Hero + CTA。
    var onHelp: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center) {
                Text("DESIGNFUND")
                    .font(FigmaOnboardingStyle.topBarTitle)
                    .kerning(-0.9)
                    .foregroundStyle(FigmaOnboardingStyle.black)
                Spacer(minLength: 16)
                Button(action: onHelp) {
                    Text("HELP")
                        .font(FigmaOnboardingStyle.helpLink)
                        .kerning(1.2)
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                }
                .buttonStyle(.plain)
            }
            .frame(height: FigmaOnboardingStyle.topBarHeight)
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            .background(FigmaOnboardingStyle.white)
            Rectangle()
                .fill(FigmaOnboardingStyle.black)
                .frame(height: 2)
        }
    }
}

struct OnboardingTopBar: View {
    var showBack: Bool = true
    var helpOpacity: Double = 1
    var backLabel: String? = nil
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                HStack {
                    if showBack {
                        HStack(spacing: 4) {
                            Button { dismiss() } label: {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(FigmaOnboardingStyle.accent)
                            }
                            if let backLabel {
                                Text(backLabel)
                                    .font(FigmaOnboardingStyle.helpLink)
                                    .foregroundStyle(FigmaOnboardingStyle.black.opacity(0.6))
                            }
                        }
                    }
                    Spacer()
                }
                Text("DESIGNFUND")
                    .font(FigmaOnboardingStyle.topBarTitle)
                    .kerning(-0.9)
                    .foregroundStyle(FigmaOnboardingStyle.black)
                HStack {
                    Spacer()
                    Text("HELP")
                        .font(FigmaOnboardingStyle.helpLink)
                        .kerning(1.2)
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                        .opacity(helpOpacity)
                }
            }
            .frame(height: FigmaOnboardingStyle.topBarHeight)
            .padding(.horizontal, FigmaOnboardingStyle.screenHorizontalPadding)
            .background(FigmaOnboardingStyle.white)
            Rectangle()
                .fill(FigmaOnboardingStyle.black)
                .frame(height: 2)
        }
    }
}

struct OnboardingFooter: View {
    var footnoteSize: Font = FigmaOnboardingStyle.footnote10
    var logoSize: Font = FigmaOnboardingStyle.manropeUI(20, weight: .heavy)
    var rowSpacing: CGFloat = 8

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(FigmaOnboardingStyle.black)
                .frame(height: 2)
            VStack(alignment: .center, spacing: rowSpacing) {
                Text("DESIGNFUND")
                    .font(logoSize)
                    .kerning(-1)
                    .foregroundStyle(FigmaOnboardingStyle.black)
                HStack(spacing: 32) {
                    Text("PRIVACY")
                    Text("TERMS")
                    Text("ACCESSIBILITY")
                }
                .font(footnoteSize)
                .kerning(0.5)
                .foregroundStyle(FigmaOnboardingStyle.black)
                Text("© 2024 DESIGNFUND. ALL RIGHTS RESERVED.")
                    .font(footnoteSize)
                    .kerning(0.5)
                    .foregroundStyle(FigmaOnboardingStyle.black)
                    .opacity(0.6)
            }
            .frame(maxWidth: .infinity)
            .padding(FigmaOnboardingStyle.footerPadding)
            .background(FigmaOnboardingStyle.white)
        }
    }
}

struct ProgressLineBar: View {
    var filledFraction: CGFloat
    var track: Color
    var fill: Color

    var body: some View {
        ZStack(alignment: .leading) {
            Rectangle()
                .fill(track)
            GeometryReader { g in
                Rectangle()
                    .fill(fill)
                    .frame(width: g.size.width * min(1, max(0, filledFraction)))
            }
        }
        .frame(height: 2)
    }
}
