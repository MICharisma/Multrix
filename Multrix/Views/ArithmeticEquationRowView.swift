//
//  ArithmeticEquationRowView.swift
//  Multrix
//

import SwiftUI

struct ArithmeticEquationRowView: View {
    let problem: ArithmeticProblem
    let displayMode: ArithmeticDisplayMode
    let onEditLhs: () -> Void
    let onToggleOperation: () -> Void
    let onEditRhs: () -> Void
    let onRefresh: () -> Void

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Label("Current Problem", systemImage: "function")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Button(action: onRefresh) {
                    Label("New Problem", systemImage: "arrow.clockwise")
                        .font(.caption.weight(.semibold))
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
                .accessibilityLabel("New problem")
            }

            HStack(spacing: 14) {
                operandTile(
                    text: problem.lhsDisplay(mode: displayMode),
                    tint: MultrixTheme.matrixA,
                    accessibilityLabel: "Edit first operand",
                    action: onEditLhs
                )

                Button(action: onToggleOperation) {
                    VStack(spacing: 2) {
                        Text(problem.operation.symbol)
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundStyle(problem.operation.operatorColor)
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 56, height: 68)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(problem.operation.operatorColor.opacity(0.12))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(problem.operation.operatorColor.opacity(0.28), lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Toggle operation")

                operandTile(
                    text: problem.rhsDisplay(mode: displayMode),
                    tint: MultrixTheme.matrixB,
                    accessibilityLabel: "Edit second operand",
                    action: onEditRhs
                )
            }
        }
    }

    private func operandTile(
        text: String,
        tint: Color,
        accessibilityLabel: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(text)
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .minimumScaleFactor(0.45)
                    .lineLimit(1)
                    .foregroundStyle(.primary)

                HStack(spacing: 3) {
                    Image(systemName: "pencil")
                        .font(.system(size: 10, weight: .semibold))
                    Text("Edit")
                        .font(.caption2.weight(.medium))
                }
                .foregroundStyle(tint.opacity(0.85))
            }
            .frame(maxWidth: .infinity, minHeight: 74)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(MultrixTheme.subtleSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(tint.opacity(0.22), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }
}
