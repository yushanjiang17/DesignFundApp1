//
//  DFColor.swift
//  designfund1 — 设计系统 hex → SwiftUI Color 辅助。
//

import SwiftUI

extension Color {
    init(designFundHex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((designFundHex >> 16) & 0xFF) / 255,
            green: Double((designFundHex >> 8) & 0xFF) / 255,
            blue: Double(designFundHex & 0xFF) / 255,
            opacity: alpha
        )
    }
}
