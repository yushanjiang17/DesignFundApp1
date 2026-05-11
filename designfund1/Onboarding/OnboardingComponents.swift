//
//  OnboardingComponents.swift
//  designfund1
//

import SwiftUI

struct DFBlackButton: View {
    let title: String
    var isEnabled: Bool = true
    var horizontalPadding: CGFloat = 80
    var verticalPadding: CGFloat = 24
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(FigmaOnboardingStyle.buttonLabel)
                .kerning(1.4)
                .textCase(.uppercase)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
                .foregroundStyle(FigmaOnboardingStyle.white)
                // 内边距必须在 maxWidth 之前，避免「父宽 + 左右各 horizontalPadding」撑破屏幕
                .padding(.horizontal, horizontalPadding)
                .padding(.vertical, verticalPadding)
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
        .background(FigmaOnboardingStyle.black)
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.45)
    }
}

struct DFRoleSelectionCard: View {
    let imageURL: String
    let title: String
    let bodyLines: [String]
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .top) {
                    AsyncImage(url: URL(string: imageURL)) { phase in
                        if case .success(let img) = phase {
                            img
                                .resizable()
                                .scaledToFill()
                        } else {
                            FigmaOnboardingStyle.progressTrack
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 155.63)
                    .clipped()
                    .saturation(0)
                    .overlay { Color.white.opacity(0.75).saturation(0) }
                }
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(FigmaOnboardingStyle.black)
                        .frame(height: 2)
                }
                VStack(alignment: .leading, spacing: 0) {
                    Text(title)
                        .font(FigmaOnboardingStyle.manropeUI(20, weight: .heavy))
                        .textCase(.uppercase)
                        .foregroundStyle(FigmaOnboardingStyle.primaryText)
                        .padding(.bottom, 12)
                    VStack(alignment: .leading, spacing: 0) {
                        ForEach(Array(bodyLines.enumerated()), id: \.offset) { _, line in
                            Text(line)
                                .font(FigmaOnboardingStyle.body16)
                                .foregroundStyle(FigmaOnboardingStyle.bodyAlt)
                        }
                    }
                    .padding(.bottom, 48)
                    HStack {
                        Text("SELECT ROLE")
                            .font(FigmaOnboardingStyle.body16)
                            .kerning(1.6)
                            .textCase(.uppercase)
                        AsyncImage(url: URL(string: FigmaMCPImageURLs.roleSelectArrow)) { p in
                            if case .success(let i) = p { i.resizable().scaledToFit().frame(width: 16, height: 16) }
                        }
                    }
                    .foregroundStyle(FigmaOnboardingStyle.primaryText)
                }
                .padding(24)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(FigmaOnboardingStyle.white)
            .overlay(
                RoundedRectangle(cornerRadius: 0, style: .continuous)
                    .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
            )
            .padding(2)
        }
        .buttonStyle(.plain)
    }
}

struct DFChip: View {
    let title: String
    let isSelected: Bool
    var useBlueWhenSelected: Bool = false
    var titleCase: Text.Case? = .uppercase
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            Group {
                if let titleCase {
                    Text(title)
                        .textCase(titleCase)
                } else {
                    Text(title)
                }
            }
            .font(FigmaOnboardingStyle.body14Semibold)
            .kerning(0.7)
            .multilineTextAlignment(.center)
            .foregroundStyle(isSelected ? FigmaOnboardingStyle.white : FigmaOnboardingStyle.primaryText)
            .padding(.horizontal, FigmaOnboardingStyle.chipPaddingH)
            .padding(.vertical, FigmaOnboardingStyle.chipPaddingV)
            .frame(minHeight: 35)
            .background(chipBackground)
            .overlay(
                RoundedRectangle(cornerRadius: 0, style: .continuous)
                    .stroke(borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var chipBackground: Color {
        guard isSelected else { return FigmaOnboardingStyle.white }
        return useBlueWhenSelected ? FigmaOnboardingStyle.accent : FigmaOnboardingStyle.black
    }

    private var borderColor: Color {
        guard isSelected else { return FigmaOnboardingStyle.black }
        return useBlueWhenSelected ? FigmaOnboardingStyle.accent : FigmaOnboardingStyle.black
    }
}

struct FlowChips: View {
    let options: [String]
    @Binding var selected: Set<String>
    var useBlueWhenSelected: Bool = false
    var useNaturalCase: Bool = false

    private let cols = [GridItem(.adaptive(minimum: 100), spacing: 8, alignment: .leading)]

    var body: some View {
        LazyVGrid(columns: cols, alignment: .leading, spacing: 8) {
            ForEach(options, id: \.self) { opt in
                DFChip(
                    title: opt,
                    isSelected: selected.contains(opt),
                    useBlueWhenSelected: useBlueWhenSelected,
                    titleCase: useNaturalCase ? nil : .uppercase
                ) {
                    if selected.contains(opt) { selected.remove(opt) } else { selected.insert(opt) }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct DFFormField: View {
    let label: String
    @Binding var text: String
    var placeholder: String = ""
    var isMultiline: Bool = false
    var fullBorder: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(label)
                .font(FigmaOnboardingStyle.labelUppercase)
                .kerning(0.7)
                .textCase(.uppercase)
                .foregroundStyle(FigmaOnboardingStyle.black)
            ZStack(alignment: .topLeading) {
                Group {
                    if isMultiline {
                        TextField("", text: $text, prompt: Text(placeholder).foregroundStyle(FigmaOnboardingStyle.placeholder), axis: .vertical)
                            .lineLimit(3...8)
                    } else {
                        TextField("", text: $text, prompt: Text(placeholder).foregroundStyle(FigmaOnboardingStyle.placeholder))
                    }
                }
                .font(FigmaOnboardingStyle.body18)
                .padding(.horizontal, fullBorder ? 13 : 1)
                .padding(.vertical, isMultiline ? 20 : 16)
                if !fullBorder {
                    VStack {
                        Spacer()
                        Rectangle()
                            .fill(FigmaOnboardingStyle.black)
                            .frame(height: 2)
                    }
                }
            }
            .overlay {
                if fullBorder {
                    RoundedRectangle(cornerRadius: 0, style: .continuous)
                        .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
                }
            }
        }
    }
}

struct HardShadowCard<Content: View>: View {
    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack(alignment: .topLeading) {
            FigmaOnboardingStyle.black
                .offset(x: FigmaOnboardingStyle.hardShadowOffset, y: FigmaOnboardingStyle.hardShadowOffset)
            content()
                .background(FigmaOnboardingStyle.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 0, style: .continuous)
                        .stroke(FigmaOnboardingStyle.black, lineWidth: 2)
                )
        }
    }
}
