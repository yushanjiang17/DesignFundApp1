//
//  AppState.swift
//  designfund1
//

import Combine
import Foundation

@MainActor
final class AppState: ObservableObject {
    /// Onboarding → 发布后主界面切换；由 Confirmation 「GO TO DASHBOARD」置为 true。
    @Published var onboardingComplete = false

    /// 当前选择的角色；在 Role 页选择后写入。
    @Published var selectedRole: UserRole?


    /// 0...1 的整体验证进度，用于顶部进度等（按路径步数归一化）。
    @Published var progress: Double = 0

    /// Student: Signup, Profile, Project, Confirmation
    private static let studentTotalSteps: Double = 4
    /// Designer: Verify, Background, Interests, Confirmation
    private static let designerTotalSteps: Double = 4

    func setProgressForRoute(_ route: OnboardingRoute) {
        switch route {
        case .landing:
            progress = 0
        case .roleSelection:
            progress = 0.1
        case .signup:
            progress = 1 / Self.studentTotalSteps
        case .profile:
            progress = 2 / Self.studentTotalSteps
        case .project:
            progress = 3 / Self.studentTotalSteps
        case .verify:
            progress = 1 / Self.designerTotalSteps
        case .background:
            progress = 2 / Self.designerTotalSteps
        case .interests:
            progress = 3 / Self.designerTotalSteps
        case .confirmation:
            progress = 1
        }
    }

    // MARK: - 发布后（演示数据，来源于 Figma Dashboard / Discovery 节点示例文案）

    /// 学生主页场景（可在 Preview 或调试时切换）
    @Published var studentDashboardScenario: StudentDashboardScenario = .activeWithBackers

    @Published var studentFirstName = "Yushan"
    @Published var studentFullName = "YUSHAN JIANG"
    @Published var studentSchoolLine = "USC IYA PHYSICAL PRODUCTS, 2025"
    @Published var projectTitle =
        """
        Puzzle
        Seat
        """
    @Published var projectTaglineItalic = "A playful campus seating board game for effortless relaxation—where tabletop-inspired play meets outdoor ergonomics."

    @Published var fundingGoalCents = 120_000
    @Published var fundingRaisedCents = 84_000
    @Published var daysLeft = 8
    @Published var backersCount = 12
    @Published var fundedPercentDisplayed = 70

    @Published var backers: [BackerPresentation] = [
        BackerPresentation(id: "1", name: "SARAH JENKINS", jobTitle: "SR. DESIGNER", company: "NOTION", discipline: "INDUSTRIAL", supportLabel: "Funding"),
        BackerPresentation(id: "2", name: "MARCUS THORNE", jobTitle: "INDEPENDENT", company: "", discipline: "", supportLabel: "Funding + mentoring")
    ]

    @Published var mentorRequest: MentorRequestPresentation?
    @Published var mentorProfile: MentorProfilePresentation?

    @Published var backerMessages: [BackerMessagePresentation] = [
        BackerMessagePresentation(id: "m1", backerName: "SARAH JENKINS", roleSnippet: "Backer", body: "\"The Connect Four-inspired back is genius—would love sketches from your next plaza test.\"", timestampLabel: "2 HOURS AGO")
    ]

    @Published var studentPastUpdates: [PastUpdateItem] = []

    @Published var designerFirstName = "Jordan"
    @Published var designerDisplayLine = "Jordan Kim"
    @Published var designerTitle = "Sr. Designer"
    @Published var designerCompany = "Northwind Studio"

    @Published var discoveryProjects: [DiscoveryProjectStub] = []
    @Published var designerBackingRecords: [DesignerBackingRecord] = []

    /// 发布后主界面 `TabView` 选中索引（顶栏头像切到 Profile 为 tag 2）。
    @Published var studentMainTabIndex = 0
    @Published var designerMainTabIndex = 0

    init() {
        loadDemoDiscovery()
    }

    func completeOnboardingFromConfirmation() {
        onboardingComplete = true
        studentMainTabIndex = 0
        designerMainTabIndex = 0
        hydrateScenarioFromSelection()
    }

    /// 从主界面回到 Landing，可重新走完 onboarding。
    func logoutReturningToOnboarding() {
        onboardingComplete = false
        selectedRole = nil
        progress = 0
        studentMainTabIndex = 0
        designerMainTabIndex = 0
        studentPastUpdates = []
        loadDemoDiscovery()
    }

    /// 顶栏用户头像：切换到当前角色的 Profile Tab。
    func openMainAppProfileTab() {
        switch selectedRole {
        case .student: studentMainTabIndex = 2
        case .designer: designerMainTabIndex = 2
        case .none: break
        }
    }

    private func hydrateScenarioFromSelection() {
        mentorRequest = nil
        mentorProfile = nil
        switch selectedRole {
        case .student:
            applyStudentScenario(studentDashboardScenario)
        case .designer, .none:
            break
        }
    }

    func applyStudentScenario(_ scenario: StudentDashboardScenario) {
        studentDashboardScenario = scenario
        fundingRaisedCents = scenario == .emptyJustSubmitted ? 0 : (scenario == .fullyFunded ? fundingGoalCents : 84_000)
        backersCount = scenario == .emptyJustSubmitted ? 0 : (scenario == .fullyFunded ? 24 : 12)
        daysLeft = scenario == .emptyJustSubmitted ? 30 : (scenario == .fullyFunded ? 0 : 8)
        fundedPercentDisplayed = scenario == .fullyFunded ? 100 : (scenario == .emptyJustSubmitted ? 0 : 70)

        switch scenario {
        case .emptyJustSubmitted:
            backers = []
            backerMessages = []
            mentorRequest = nil
            mentorProfile = nil
        case .activeWithBackers:
            backers = Self.sampleBackers
            backerMessages = Self.sampleMessages
            mentorRequest = MentorRequestPresentation(id: "mr1", mentorName: "ELENA PARK", background: "Furniture prototyping lead; outdoor seating for education campuses.", message: "I can help tighten your lasercut joinery sequencing and rotational base ergonomics.")
            mentorProfile = nil
        case .mentorMatched:
            backers = Self.sampleBackers
            backerMessages = Self.sampleMessages
            mentorRequest = nil
            mentorProfile = MentorProfilePresentation(name: "ELENA PARK", title: "Furniture Designer", company: "Lumen Labs", discipline: "INDUSTRIAL", school: "USC IYA")
        case .fullyFunded:
            backers = Self.sampleBackers
            backerMessages = Self.sampleMessages
            mentorRequest = nil
            mentorProfile = MentorProfilePresentation(name: "ELENA PARK", title: "Furniture Designer", company: "Lumen Labs", discipline: "INDUSTRIAL", school: "USC IYA")
        }
    }

    private static let sampleBackers: [BackerPresentation] = [
        BackerPresentation(id: "1", name: "SARAH JENKINS", jobTitle: "SR. DESIGNER", company: "NOTION", discipline: "INDUSTRIAL", supportLabel: "Funding"),
        BackerPresentation(id: "2", name: "MARCUS THORNE", jobTitle: "INDEPENDENT CURATOR", company: "", discipline: "", supportLabel: "Funding + mentoring")
    ]

    private static let sampleMessages: [BackerMessagePresentation] = [
        BackerMessagePresentation(id: "m1", backerName: "SARAH JENKINS", roleSnippet: "Backer", body: "\"The Connect Four-inspired back is genius—would love sketches from your next plaza test day.\"", timestampLabel: "2 HOURS AGO")
    ]

    func loadDemoDiscovery() {
        discoveryProjects = [
            DiscoveryProjectStub(
                id: "p1",
                schoolAccent: "USC IYA",
                studentName: "Yushan Jiang",
                projectTitle: """
                Puzzle
                Seat
                """,
                descriptionOneLine: "Adaptive outdoor seating for campus life—relaxation, social play, and ergonomics.",
                raisedInCents: 84_000,
                goalInCents: 120_000,
                backers: 12,
                mentorMatched: false,
                badgeText: "NEW PROJECT",
                heroImageURL: nil,
                heroImageAssetName: "PuzzleSeatHero",
                detailGalleryAssetNames: (1 ... 13).map { String(format: "PuzzleSeatPage%02d", $0) }
            ),
            DiscoveryProjectStub(
                id: "p2",
                schoolAccent: "PARSONS",
                studentName: "Yushan Jiang",
                projectTitle: "3woH Welcome",
                descriptionOneLine: "Explore a living, emotional world through messy space, memory, and a DIY gyro-linked controller.",
                raisedInCents: 558_000,
                goalInCents: 600_000,
                backers: 42,
                mentorMatched: true,
                badgeText: "MENTOR",
                heroImageURL: nil,
                heroImageAssetName: "ThreeWoHCover",
                detailGalleryAssetNames: [
                    "ThreeWoHDevlog03", "ThreeWoHDevlog04", "ThreeWoHDevlog05",
                    "ThreeWoHDevlog06", "ThreeWoHDevlog07", "ThreeWoHDevlog08",
                    "ThreeWoHDevlog09", "ThreeWoHDevlog10", "ThreeWoHDevlog11"
                ]
            )
        ]
        designerBackingRecords = [
            DesignerBackingRecord(id: "b1", projectTitle: "Puzzle Seat", studentName: "Yushan Jiang", school: "USC IYA", amountCents: 5000, isFunded: false, isMentor: false)
        ]
    }

    func postStudentUpdate(body: String) {
        guard !body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        let title = body.split(separator: "\n").first.map(String.init) ?? body
        let stamp = ISO8601DateFormatter().string(from: Date()).prefix(10)
        studentPastUpdates.insert(.seeded(String(title.prefix(120)), String(stamp)), at: 0)
    }

    func recordDesignerContribution(project: DiscoveryProjectStub, cents: Int) {
        designerBackingRecords.append(
            DesignerBackingRecord(id: UUID().uuidString, projectTitle: project.projectTitle.replacingOccurrences(of: "\n", with: " "), studentName: project.studentName, school: project.schoolAccent, amountCents: cents, isFunded: false, isMentor: false)
        )
        discoveryProjects = discoveryProjects.map { p in
            guard p.id == project.id else { return p }
            var raised = p.raisedInCents + cents
            if raised > p.goalInCents { raised = p.goalInCents }
            return DiscoveryProjectStub(id: p.id, schoolAccent: p.schoolAccent, studentName: p.studentName, projectTitle: p.projectTitle, descriptionOneLine: p.descriptionOneLine, raisedInCents: raised, goalInCents: p.goalInCents, backers: p.backers + 1, mentorMatched: p.mentorMatched, badgeText: p.badgeText, heroImageURL: p.heroImageURL, heroImageAssetName: p.heroImageAssetName, detailGalleryAssetNames: p.detailGalleryAssetNames)
        }
    }
}
