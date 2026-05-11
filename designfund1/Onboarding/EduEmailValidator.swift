//
//  EduEmailValidator.swift
//  designfund1
//

import Foundation

enum EduEmailValidator {
    /// 要求含「@」且主域为 .edu 结尾的邮箱（不区分大小写），用于学校邮箱校验。
    static func isValidEduEmail(_ raw: String) -> Bool {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let at = trimmed.firstIndex(of: "@") else { return false }
        let domain = String(trimmed[trimmed.index(after: at)...])
        return !domain.isEmpty && domain.localizedCaseInsensitiveContains(".")
            && domain.lowercased().hasSuffix(".edu")
    }
}
