//
//  PostOnboardingModels.swift — 发布后流程演示数据模型（与设计稿字段对齐）。
//

import Foundation

enum StudentDashboardScenario: CaseIterable {
    case emptyJustSubmitted
    case activeWithBackers
    case mentorMatched
    case fullyFunded
}

enum FundingFilter: String, CaseIterable, Identifiable {
    case all = "ALL"
    case needsFunding = "NEEDS FUNDING"
    case nearlyFunded = "NEARLY FUNDED"
    var id: String { rawValue }

    /// 归一化筹款进度阈值：<90% 归为 needs，≥90% 且未足额为 nearly（演示数据）。
    func matchesFundingRatio(_ ratio: Double) -> Bool {
        switch self {
        case .all: true
        case .needsFunding: ratio < 0.9
        case .nearlyFunded: ratio >= 0.9 && ratio < 1
        }
    }

    func matchesProject(_ project: DiscoveryProjectStub) -> Bool {
        let ratio = Double(project.raisedInCents) / Double(max(project.goalInCents, 1))
        return matchesFundingRatio(ratio)
    }
}
struct DiscoveryProjectStub: Identifiable, Hashable {
    let id: String
    let schoolAccent: String
    let studentName: String
    let projectTitle: String
    let descriptionOneLine: String
    let raisedInCents: Int
    let goalInCents: Int
    let backers: Int
    let mentorMatched: Bool
    let badgeText: String
    let heroImageURL: String?
    /// `Assets.xcassets` 图名（与封面卡主图对齐：puzzleseat.pdf / 作品集截图）。
    let heroImageAssetName: String?
    /// 详情页纵向展开的附加图序列（如幻灯片／过程板）；与封面独立。
    let detailGalleryAssetNames: [String]?
}

struct BackerPresentation: Identifiable, Hashable {
    let id: String
    let name: String
    let jobTitle: String
    let company: String
    let discipline: String
    let supportLabel: String
}

struct MentorRequestPresentation: Identifiable, Hashable {
    let id: String
    let mentorName: String
    let background: String
    let message: String
}

struct BackerMessagePresentation: Identifiable, Hashable {
    let id: String
    let backerName: String
    let roleSnippet: String
    let body: String
    let timestampLabel: String
}

struct MentorProfilePresentation: Hashable {
    let name: String
    let title: String
    let company: String
    let discipline: String
    let school: String
}

enum PastUpdateItem: Identifiable, Hashable {
    case seeded(String, String)
    var id: String {
        switch self {
        case .seeded(let t, let ts): return "\(t)-\(ts)"
        }
    }
}

struct DesignerBackingRecord: Identifiable, Hashable {
    let id: String
    let projectTitle: String
    let studentName: String
    let school: String
    let amountCents: Int
    var isFunded: Bool
    var isMentor: Bool
}
