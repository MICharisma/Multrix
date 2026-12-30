//
//  ArithmeticAnswerRowView.swift
//  Multrix
//

import SwiftUI

struct ArithmeticAnswerRowView: View {
    let problem: ArithmeticProblem
    let displayMode: ArithmeticDisplayMode
    let showAnswer: Bool
    let onToggleShowAnswer: () -> Void
    let canExplain: Bool
    let onExplain: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            HStack(spacing: 10) {
                Text("=")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.secondary)

                Text(showAnswer ? problem.answerDisplay(mode: displayMode) : "?")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(showAnswer ? MultrixTheme.result : .secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.55)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(showAnswer ? MultrixTheme.result.opacity(0.12) : MultrixTheme.subtleSurface)
            )

            Spacer(minLength: 8)

            HStack(spacing: 8) {
                Button {
                    onToggleShowAnswer()
                } label: {
                    Label(showAnswer ? "Hide" : "Show Answer", systemImage: showAnswer ? "eye.slash" : "eye")
                        .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(.bordered)

                if showAnswer && canExplain {
                    Button {
                        onExplain()
                    } label: {
                        Label("Explain", systemImage: "list.bullet.indent")
                            .font(.subheadline.weight(.semibold))
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
    }
}
