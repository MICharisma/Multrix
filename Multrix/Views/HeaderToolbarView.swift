//
//  HeaderToolbarView.swift
//  Multrix
//

import SwiftUI

struct HeaderToolbarView: View {
    let rowsA: Int
    let shared: Int
    let colsB: Int
    let isAnimating: Bool
    let isPaused: Bool
    let onPauseTapped: () -> Void
    let onSettingsTapped: () -> Void

    init(
        rowsA: Int = 4,
        shared: Int = 4,
        colsB: Int = 4,
        isAnimating: Bool,
        isPaused: Bool,
        onPauseTapped: @escaping () -> Void,
        onSettingsTapped: @escaping () -> Void
    ) {
        self.rowsA = rowsA
        self.shared = shared
        self.colsB = colsB
        self.isAnimating = isAnimating
        self.isPaused = isPaused
        self.onPauseTapped = onPauseTapped
        self.onSettingsTapped = onSettingsTapped
    }

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Matrix Multiplication")
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)

                HStack(spacing: 6) {
                    dimensionBadge("A \(rowsA)×\(shared)", color: MultrixTheme.matrixA)
                    Text("×")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)
                    dimensionBadge("B \(shared)×\(colsB)", color: MultrixTheme.matrixB)
                    Text("=")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)
                    dimensionBadge("Result \(rowsA)×\(colsB)", color: MultrixTheme.result)
                }
            }

            Spacer(minLength: 8)

            HStack(spacing: 8) {
                if isAnimating {
                    pauseButton
                }
                settingsButton
            }
        }
        .padding(.top, 4)
    }

    private func dimensionBadge(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.caption.weight(.semibold).monospacedDigit())
            .foregroundStyle(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color.opacity(0.12), in: Capsule())
    }

    private var pauseButton: some View {
        Button(action: onPauseTapped) {
            Label(isPaused ? "Resume" : "Pause", systemImage: isPaused ? "play.fill" : "pause.fill")
                .font(.subheadline.weight(.semibold))
        }
        .buttonStyle(.borderedProminent)
        .tint(MultrixTheme.selected)
        .accessibilityIdentifier("toolbar.pause")
    }

    private var settingsButton: some View {
        Button(action: onSettingsTapped) {
            Label("Settings", systemImage: "slider.horizontal.3")
                .font(.subheadline.weight(.semibold))
        }
        .buttonStyle(.bordered)
        .accessibilityLabel("Preferences")
        .accessibilityIdentifier("toolbar.preferences")
    }
}

#Preview("Default") {
    HeaderToolbarView(
        rowsA: 4,
        shared: 4,
        colsB: 4,
        isAnimating: false,
        isPaused: false,
        onPauseTapped: {},
        onSettingsTapped: {}
    )
    .padding()
}
