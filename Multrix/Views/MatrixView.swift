//
//  MatrixView.swift
//  Multrix
//
//  Created by Mike Schwab on 1/13/26.
//

import SwiftUI

struct MatrixView: View {
    @Binding var matrix: Matrix
    let matrixIndex: Int  // 0 = A, 1 = B
    var highlightedRow: Int? = nil
    var highlightedCol: Int? = nil
    var cellSize: CGFloat = 50
    var animatingCells: Bool = false
    let onCellTap: (Int, Int) -> Void

    private var accentColor: Color {
        matrixIndex == 0 ? MultrixTheme.matrixA : MultrixTheme.matrixB
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            // Column index headers
            HStack(spacing: 5) {
                Color.clear
                    .frame(width: 22, height: 16)
                ForEach(0..<matrix.cols, id: \.self) { col in
                    let isColActive = highlightedCol == col
                    Text("C\(col + 1)")
                        .font(.system(size: 10.5, weight: isColActive ? .bold : .medium, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(isColActive ? accentColor : .secondary)
                        .frame(width: cellSize, height: 16)
                }
            }

            ForEach(0..<matrix.rows, id: \.self) { row in
                let isRowActive = highlightedRow == row
                HStack(spacing: 5) {
                    Text("R\(row + 1)")
                        .font(.system(size: 10.5, weight: isRowActive ? .bold : .medium, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(isRowActive ? accentColor : .secondary)
                        .frame(width: 22, alignment: .trailing)

                    ForEach(0..<matrix.cols, id: \.self) { col in
                        let isHighlighted = (highlightedRow == row) || (highlightedCol == col)
                        let shouldDim = animatingCells && isHighlighted
                        MatrixCellView(
                            value: matrix.values[row][col],
                            isHighlighted: isHighlighted,
                            highlightColor: accentColor,
                            cellSize: cellSize,
                            cellId: CellIdentifier(matrix: matrixIndex, row: row, col: col),
                            dimmed: shouldDim
                        ) {
                            onCellTap(row, col)
                        }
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
                .strokeBorder(accentColor.opacity(0.28), lineWidth: 1.25)
        )
    }
}

#Preview {
    @Previewable @State var matrix = Matrix(rows: 3, cols: 4)
    VStack {
        MatrixView(matrix: $matrix, matrixIndex: 0, highlightedRow: 1) { row, col in
            print("Tapped \(row), \(col)")
        }
    }
    .padding()
}
