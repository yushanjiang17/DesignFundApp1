//
//  PostOnboardingDesign.swift — 发布后界面补充令牌（取自 Figma 节点 Project Dashboard / Discovery Feed MCP 产出）。
//

import SwiftUI

enum PostOnboardingDesign {
    /// 引用块 / italic 次级说明（正文 #52525B）
    static let quoteItalic = Color(designFundHex: 0x52525B)
    /// Mentor 空白态虚线边框
    static let dashedPlaceholderBorder = Color(designFundHex: 0xD4D4D8)
    /// Mentor 占位符文案
    static let dashedPlaceholderIcon = Color(designFundHex: 0xA1A1AA)
    /// 大图区下方回复框顶部分割
    static let replyFieldTopBorder = Color(designFundHex: 0xF4F4F5)
    /// Backer 头像底
    static let avatarBackground = Color(designFundHex: 0xF4F4F5)
    /// 次要灰条（Funding status 次要文字）
    static let tertiaryLabel = Color(designFundHex: 0x5E5E5E)

    /// 粗进度（Dashboard / Discovery 共用）高 4pt
    static let progressBarHeightThick: CGFloat = 4
    /// 「FILTER BY」字距（Figma 1:786 tracking 约 10%）
    static let filterLabelTrackingPt: CGFloat = 1.4

    /// 成功绿（Funded badge）
    static let fundedGreen = Color(designFundHex: 0x15803D)
}
