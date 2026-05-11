//
//  PostChromeHeader.swift — 发布后顶部栏（对齐 Figma「STUDENT FUND」12px Bold + #03f）。
//

import SwiftUI

struct PostChromeHeader: View {
    var trailingSystemImage: String? = "person.circle"
    let title: String
    /// 提供时右侧头像可点（进入主界面 Profile Tab）。
    var onProfileTap: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                HStack(spacing: 16) {
                    Image(systemName: "circle.grid.cross.fill")
                        .font(.system(size: 17))
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                    Text(title)
                        .font(FigmaOnboardingStyle.manropeUI(16, weight: .bold))
                        .kerning(1.6)
                        .textCase(.uppercase)
                        .foregroundStyle(FigmaOnboardingStyle.accent)
                    Spacer()
                }
                if let trailingSystemImage {
                    HStack {
                        Spacer()
                        trailingIcon(systemName: trailingSystemImage)
                    }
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
    private func trailingIcon(systemName: String) -> some View {
        if let onProfileTap {
            Button(action: onProfileTap) {
                Image(systemName: systemName)
                    .font(.system(size: 20))
                    .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.85))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Profile")
        } else {
            Image(systemName: systemName)
                .font(.system(size: 20))
                .foregroundStyle(FigmaOnboardingStyle.primaryText.opacity(0.85))
        }
    }
}
