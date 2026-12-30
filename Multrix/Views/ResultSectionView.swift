//
//  ResultSectionView.swift
//  Multrix
//

import SwiftUI

struct ResultSectionView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    let result: [[Int]]
    let matrixA: Matrix
    let matrixB: Matrix
    let selectedRow: Int?
    let selectedCol: Int?
    let isAnimatingSequence: Bool
    let isChangeGameActive: Bool
    let changedResultCells: Set<ResultCellIdentifier>
    let changeGameMessage: String?
    let isChangeGameButtonDisabled: Bool
    @Binding var showOriginalResult: Bool
    let contentWidth: CGFloat
    var cellSize: CGFloat = 50
    let onCellSelected: (_ row: Int?, _ col: Int?) -> Void
    let onAnimateTapped: () -> Void
    let onAnimateAllTapped: () -> Void
    let onAnimateRandomTapped: () -> Void
    let onChangeGameTapped: () -> Void

    var body: some View {
        if horizontalSizeClass == .regular {
            iPadLayout
        } else {
            iPhoneLayout
        }
    }

    // MARK: - Layouts

    private var iPadLayout: some View {
        HStack(alignment: .top, spacing: 24) {
            if let row = selectedRow, let col = selectedCol {
                breakdownPanel(row: row, col: col)
                    .frame(width: 320)
            } else {
                emptySelectionHintCard
                    .frame(width: 320)
            }

            resultMatrixSection
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .transition(.opacity.combined(with: .scale(scale: 0.98)))
    }

    private var iPhoneLayout: some View {
        VStack(spacing: 16) {
            resultMatrixSection
                .frame(maxWidth: contentWidth)

            if let row = selectedRow, let col = selectedCol {
                breakdownPanel(row: row, col: col)
                    .frame(maxWidth: contentWidth)
            }
        }
        .transition(.opacity.combined(with: .scale(scale: 0.98)))
    }

    // MARK: - Subviews

    private var emptySelectionHintCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Inspect Any Cell", systemImage: "hand.tap")
                .font(.headline)
                .foregroundStyle(MultrixTheme.selected)
            Text("Tap a cell in the Result matrix to highlight the matching Row in Matrix A and Column in Matrix B, inspect every multiplication step, or watch it animate.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .multrixCard(padding: 16, cornerRadius: 16)
    }

    private func breakdownPanel(row: Int, col: Int) -> some View {
        VStack(spacing: 10) {
            CalculationBreakdownView(
                matrixA: matrixA,
                matrixB: matrixB,
                resultRow: row,
                resultCol: col,
                resultValue: result[row][col],
                onAnimateTapped: onAnimateTapped,
                onAnimateAllTapped: onAnimateAllTapped,
                onAnimateRandomTapped: onAnimateRandomTapped,
                isAnimatingSequence: isAnimatingSequence || isChangeGameActive
            )

            if isChangeGameActive {
                Toggle(isOn: $showOriginalResult) {
                    Text(showOriginalResult ? "Showing original result" : "Showing changed result")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)
                }
                .toggleStyle(.switch)
                .multrixCard(padding: 12, cornerRadius: 12)
            }
        }
    }

    private var resultMatrixSection: some View {
        VStack(spacing: 10) {
            HStack(spacing: 6) {
                Circle()
                    .fill(MultrixTheme.result)
                    .frame(width: 8, height: 8)
                Text("Result")
                    .font(.headline)
                    .accessibilityIdentifier("result.title")
                Text("\(matrixA.rows)×\(matrixB.cols)")
                    .font(.caption.weight(.semibold).monospacedDigit())
                    .foregroundStyle(MultrixTheme.result)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 2)
                    .background(MultrixTheme.result.opacity(0.12), in: Capsule())
            }

            Text(isChangeGameActive
                 ? "Red cells changed — fix the altered input cell in A or B"
                 : "Tap any cell to inspect its Row × Column dot product")
                .font(.caption)
                .foregroundStyle(isChangeGameActive ? MultrixTheme.changed : .secondary)
                .multilineTextAlignment(.center)
                .accessibilityIdentifier("result.hint")

            ResultMatrixView(
                values: result,
                selectedRow: selectedRow,
                selectedCol: selectedCol,
                changedCells: changedResultCells,
                cellSize: cellSize
            ) { row, col in
                if selectedRow == row && selectedCol == col {
                    onCellSelected(nil, nil)
                } else {
                    onCellSelected(row, col)
                }
            }

            VStack(spacing: 6) {
                Button(action: onChangeGameTapped) {
                    Label(
                        isChangeGameActive ? "New Mystery Change" : "Start Find-the-Change",
                        systemImage: "sparkle.magnifyingglass"
                    )
                    .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
                .disabled(isChangeGameButtonDisabled)

                if let changeGameMessage {
                    Text(changeGameMessage)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
            }
            .padding(.top, 4)
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("result.matrix")
    }
}
