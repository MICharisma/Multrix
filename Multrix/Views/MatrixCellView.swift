//
//  MatrixCellView.swift
//  Multrix
//
//  Created by Mike Schwab on 1/13/26.
//

import SwiftUI

struct MatrixCellView: View {
    let value: Int?
    let isHighlighted: Bool
    let highlightColor: Color
    let cellSize: CGFloat
    let cellId: CellIdentifier?
    let dimmed: Bool
    let onTap: () -> Void

    init(
        value: Int?,
        isHighlighted: Bool,
        highlightColor: Color = MultrixTheme.selected,
        cellSize: CGFloat = 50,
        cellId: CellIdentifier? = nil,
        dimmed: Bool = false,
        onTap: @escaping () -> Void
    ) {
        self.value = value
        self.isHighlighted = isHighlighted
        self.highlightColor = highlightColor
        self.cellSize = cellSize
        self.cellId = cellId
        self.dimmed = dimmed
        self.onTap = onTap
    }

    private var isEmpty: Bool { value == nil }

    private var fillColor: Color {
        if isHighlighted {
            return highlightColor.opacity(0.22)
        } else if isEmpty {
            return MultrixTheme.missing.opacity(0.14)
        } else {
            return MultrixTheme.subtleSurface
        }
    }

    private var strokeColor: Color {
        if isHighlighted {
            return highlightColor
        } else if isEmpty {
            return MultrixTheme.missing
        } else {
            return MultrixTheme.hairline
        }
    }

    private var strokeWidth: CGFloat {
        (isHighlighted || isEmpty) ? 2 : 1
    }

    private var accessibilityIdentifier: String {
        let matrix = cellId?.matrix ?? -1
        let row = cellId?.row ?? -1
        let col = cellId?.col ?? -1
        return "matrix.\(matrix).cell.\(row).\(col)"
    }

    private var accessibilityValueDescription: String {
        if let value { return "value \(value)" }
        return "empty"
    }

    private var accessibilityLabel: String {
        guard let cellId else { return "Matrix cell" }
        let matrixName = cellId.matrix == 0 ? "Matrix A" : "Matrix B"
        return "\(matrixName) cell \(cellId.row + 1) \(cellId.col + 1), \(accessibilityValueDescription)"
    }

    private var accessibilityValue: String {
        if let value { return "\(value)" }
        return "empty"
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(fillColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .strokeBorder(
                            strokeColor,
                            style: StrokeStyle(
                                lineWidth: strokeWidth,
                                dash: isEmpty && !isHighlighted ? [4, 3] : []
                            )
                        )
                )

            if let val = value {
                Text("\(val)")
                    .font(.system(size: max(15, cellSize * 0.38), weight: isHighlighted ? .bold : .semibold, design: .rounded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .foregroundStyle(isHighlighted ? highlightColor : .primary)
            } else {
                Text("?")
                    .font(.system(size: max(16, cellSize * 0.42), weight: .bold, design: .rounded))
                    .foregroundStyle(MultrixTheme.missing)
            }
        }
        .frame(width: cellSize, height: cellSize)
        .opacity(dimmed ? 0.3 : 1.0)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap()
        }
        .accessibilityElement()
        .accessibilityIdentifier(accessibilityIdentifier)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(accessibilityValue)
        .accessibilityAddTraits(.isButton)
        .background(
            GeometryReader { geo in
                Color.clear
                    .preference(
                        key: CellPositionPreferenceKey.self,
                        value: cellId != nil && isHighlighted ? [
                            CellPositionData(
                                id: cellId!,
                                frame: geo.frame(in: .named(MatrixCoordinateSpace.name)),
                                value: value ?? 0
                            )
                        ] : []
                    )
            }
        )
    }
}

#Preview {
    HStack {
        MatrixCellView(value: 5, isHighlighted: false, onTap: {})
        MatrixCellView(value: nil, isHighlighted: false, onTap: {})
        MatrixCellView(value: 7, isHighlighted: true, highlightColor: .blue, onTap: {})
    }
}
