//
//  ResultMatrixView.swift
//  Multrix
//
//  Created by Mike Schwab on 1/13/26.
//

import SwiftUI

struct ResultMatrixView: View {
    let values: [[Int]]
    let selectedRow: Int?
    let selectedCol: Int?
    let changedCells: Set<ResultCellIdentifier>
    var cellSize: CGFloat = 50
    let onCellTap: (Int, Int) -> Void

    private var rows: Int { values.count }
    private var cols: Int { values.first?.count ?? 0 }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 5) {
                Color.clear
                    .frame(width: 22, height: 16)
                ForEach(0..<cols, id: \.self) { col in
                    let isColActive = selectedCol == col
                    Text("C\(col + 1)")
                        .font(.system(size: 10.5, weight: isColActive ? .bold : .medium, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(isColActive ? MultrixTheme.matrixB : .secondary)
                        .frame(width: cellSize, height: 16)
                }
            }

            ForEach(0..<rows, id: \.self) { row in
                let isRowActive = selectedRow == row
                HStack(spacing: 5) {
                    Text("R\(row + 1)")
                        .font(.system(size: 10.5, weight: isRowActive ? .bold : .medium, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(isRowActive ? MultrixTheme.matrixA : .secondary)
                        .frame(width: 22, alignment: .trailing)

                    ForEach(0..<cols, id: \.self) { col in
                        let isSelected = row == selectedRow && col == selectedCol
                        let isChanged = changedCells.contains(ResultCellIdentifier(row: row, col: col))
                        Button {
                            onCellTap(row, col)
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(fillColor(isSelected: isSelected, isChanged: isChanged))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .strokeBorder(
                                                strokeColor(isSelected: isSelected, isChanged: isChanged),
                                                lineWidth: isSelected ? 2.2 : 1
                                            )
                                    )

                                Text("\(values[row][col])")
                                    .font(.system(size: max(14, cellSize * 0.34), weight: isSelected ? .bold : .semibold, design: .rounded))
                                    .monospacedDigit()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.45)
                                    .padding(.horizontal, 3)
                                    .foregroundStyle(isSelected ? MultrixTheme.selected : (isChanged ? MultrixTheme.changed : .primary))
                            }
                            .frame(width: cellSize, height: cellSize)
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("result.cell.\(row).\(col)")
                        .accessibilityLabel("Result cell \(row + 1) \(col + 1)")
                        .accessibilityValue("\(values[row][col])")
                        .background(
                            GeometryReader { geo in
                                Color.clear.preference(
                                    key: ResultCellPositionPreferenceKey.self,
                                    value: [
                                        ResultCellPositionData(
                                            id: ResultCellIdentifier(row: row, col: col),
                                            frame: geo.frame(in: .named(MatrixCoordinateSpace.name))
                                        )
                                    ]
                                )
                            }
                        )
                    }
                }
            }
        }
        .padding(.top, 6)
        .padding(.trailing, 10)
        .padding(.bottom, 10)
        .padding(.leading, 6)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(MultrixTheme.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(MultrixTheme.result.opacity(0.4), lineWidth: 1.5)
        )
        .accessibilityElement(children: .contain)
    }

    private func fillColor(isSelected: Bool, isChanged: Bool) -> Color {
        if isSelected {
            return MultrixTheme.selected.opacity(0.22)
        }
        if isChanged {
            return MultrixTheme.changed.opacity(0.18)
        }
        return MultrixTheme.result.opacity(0.09)
    }

    private func strokeColor(isSelected: Bool, isChanged: Bool) -> Color {
        if isSelected {
            return MultrixTheme.selected
        }
        if isChanged {
            return MultrixTheme.changed.opacity(0.75)
        }
        return MultrixTheme.result.opacity(0.32)
    }
}
