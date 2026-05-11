//
//  FigmaOnboardingStyle.swift
//  designfund1
//
//  Onboarding 视觉令牌（色值、字阶、间距）。正文字体按 Manrope、标题按 Newsreader；
//  未打包字体文件时使用系统 Sans/Serif 近似。

import SwiftUI

enum FigmaOnboardingStyle {
    // MARK: - 颜色
    static let screenBackground = Color(designFundHex: 0xF9F9F9)
    static let white = Color(designFundHex: 0xFFFFFF)
    static let primaryText = Color(designFundHex: 0x1A1C1C)
    static let secondaryText = Color(designFundHex: 0x5E5E5E)
    static let bodyAlt = Color(designFundHex: 0x444657)
    /// `text-[#03f]` 等
    static let accent = Color(designFundHex: 0x0033FF)
    /// 步骤标签等；如 `text-[#0024c1]`
    static let stepBlue = Color(designFundHex: 0x0024C1)
    static let placeholder = Color(designFundHex: 0x6B7280)
    static let placeholderLight = Color(designFundHex: 0xA1A1AA)
    static let black = Color(designFundHex: 0x000000)
    static let progressTrack = Color(designFundHex: 0xE2E2E2)
    static let progressTrackAlt = Color(designFundHex: 0xE4E4E7)
    static let progressTrackDesigner = Color(designFundHex: 0xEEEEEE)
    static let errorText = Color(designFundHex: 0xFF3B30)
    static let legalDivider = Color(designFundHex: 0xC4C5DA)
    static let legalLabel = Color(designFundHex: 0x747689)
    static let borderLight = Color(designFundHex: 0xEEEEEE)
    static let borderRow = Color.black.opacity(0.1)

    // MARK: - Typography（字号 / 行高来自 Figma 出码）
    static func newsreaderTitle(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    static func manropeUI(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    static let heroTitle = newsreaderTitle(64)
    static let heroTitleLeading: CGFloat = 70.4
    static let title40 = newsreaderTitle(40)
    static let title64Confirmation = newsreaderTitle(64)
    static let statHeading = newsreaderTitle(32, weight: .medium)
    static let overline = manropeUI(12, weight: .semibold)
    static let pathBadge = manropeUI(14, weight: .semibold)
    static let body18 = manropeUI(18)
    static let body16 = manropeUI(16)
    static let body14 = manropeUI(14)
    static let body14Semibold = manropeUI(14, weight: .semibold)
    static let labelUppercase = manropeUI(14, weight: .semibold)
    static let buttonLabel = manropeUI(14, weight: .semibold)
    static let caption12 = manropeUI(12)
    static let footnote10 = manropeUI(10, weight: .medium)
    static let topBarTitle = manropeUI(18, weight: .heavy)
    static let helpLink = manropeUI(12, weight: .bold)
    static let projectTitle32 = newsreaderTitle(32, weight: .medium)

    // MARK: - 布局参考（iPhone 17 Pro Max 竖屏逻辑尺寸 440×956 pt @3x）
    /// 全屏内容区最大逻辑宽度，用于多机型与 iPad 分屏时避免版心宽过 Figma/手机设计值。
    static let designReferenceWidth: CGFloat = 440
    static let designReferenceHeight: CGFloat = 956

    static func layoutContentWidth(availableWidth: CGFloat) -> CGFloat {
        min(availableWidth, designReferenceWidth)
    }

    static let screenHorizontalPadding: CGFloat = 24
    static let topBarHeight: CGFloat = 64
    static let blockSpacing: CGFloat = 24
    static let inputBorderWidth: CGFloat = 1
    static let inputBorderThick: CGFloat = 2
    static let cardCornerRadius: CGFloat = 0
    static let chipPaddingH: CGFloat = 25
    static let chipPaddingV: CGFloat = 9
    static let hardShadowOffset: CGFloat = 8
    static let footerPadding: CGFloat = 48
}

/// Discipline 选项（Figma: Student Profile 1:44–1:58）
let profileDisciplineOptions: [String] = [
    "GRAPHIC DESIGN", "INDUSTRIAL DESIGN", "UX / INTERACTION", "ILLUSTRATION",
    "FASHION", "ARCHITECTURE", "FILM / ANIMATION", "OTHER"
]

/// （Figma: Student Project 1:480–1:488）
let projectFundingChips: [String] = [
    "MATERIALS", "PRINTING / FABRICATION", "SOFTWARE / TOOLS", "TRAVEL / EXHIBITION", "RESEARCH"
]

/// Designer Background — 主修（Figma 1:695–1:709 文案）
let designerDisciplineChips: [String] = [
    "GRAPHIC DESIGN", "INDUSTRIAL DESIGN", "UX / INTERACTION", "ILLUSTRATION", "FASHION",
    "ARCHITECTURE", "FILM / ANIMATION", "OTHER"
]

/// Project themes（Figma: Designer Interests 1:533–1:547）
let designerProjectThemes: [String] = [
    "Sustainability", "Social impact", "Technology", "Culture & identity",
    "Accessibility", "Craft & materials", "Experimental", "Commercial"
]

/// Target schools（Figma: 1:556–1:570；「Any school」在 UI 中单独高亮为选中态样式）
let designerTargetSchools: [String] = [
    "RISD", "Parsons", "CalArts", "SVA", "ArtCenter", "MICA", "SCAD", "Any school"
]
