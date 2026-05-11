//
//  OnboardingRoute.swift
//  designfund1
//

import Foundation

/// 导航目标，顺序由用户从 Role 起在 Student / Designer 路径二选一。
enum OnboardingRoute: Hashable {
    case landing
    case roleSelection
    case signup
    case profile
    case project
    case verify
    case background
    case interests
    case confirmation
}
