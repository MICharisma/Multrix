//
//  InputMatricesSectionView.swift
//  Multrix
//

import SwiftUI

struct InputMatricesSectionView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    @Binding var matrixA: Matrix
    @Binding var matrixB: Matrix
    let selectedResultRow: Int?
    let selectedResultCol: Int?
    let sharedDimension: Int
    var hasResult: Bool = false
    var isAnimating: Bool = false
    var cellSize: CGFloat = 50
    let onCellTapped: (_ matrix: Int, _ row: Int, _ col: Int) -> Void
    let onAnimationAreaChanged: (CGRect) -> Void

    var body: some View {
        if horizontalSizeClass == .regular {
            iPadLayout
        } else {
            iPhoneLayout
        }
    }

    // MARK: - Layouts

    private var iPadLayout: some View {
        HStack(alignment: .center, spacing: hasResult ? 14 : 20) {
            matrixAView
            multiplicationSymbol
            matrixBView

            if hasResult {
                animationTargetArea
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private var iPhoneLayout: some View {
        VStack(spacing: 14) {
            matrixAView
            multiplicationSymbol
            matrixBView

            if hasResult && selectedResultRow != nil && selectedResultCol != nil {
                animationTargetAreaPhone
                    .transition(.opacity)
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Subviews

    private var matrixAView: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Circle()
                    .fill(MultrixTheme.matrixA)
                    .frame(width: 8, height: 8)
                Text("Matrix A")
                    .font(.headline)
                Text("\(matrixA.rows)×\(matrixA.cols)")
                    .font(.caption.weight(.semibold).monospacedDigit())
                    .foregroundStyle(MultrixTheme.matrixA)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 2)
                    .background(MultrixTheme.matrixA.opacity(0.12), in: Capsule())
            }

            MatrixView(
                matrix: $matrixA,
                matrixIndex: 0,
                highlightedRow: selectedResultRow,
                cellSize: cellSize,
                animatingCells: false
            ) { row, col in
                onCellTapped(0, row, col)
            }
        }
    }

    private var matrixBView: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Circle()
                    .fill(MultrixTheme.matrixB)
                    .frame(width: 8, height: 8)
                Text("Matrix B")
                    .font(.headline)
                Text("\(matrixB.rows)×\(matrixB.cols)")
                    .font(.caption.weight(.semibold).monospacedDigit())
                    .foregroundStyle(MultrixTheme.matrixB)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 2)
                    .background(MultrixTheme.matrixB.opacity(0.12), in: Capsule())
            }

            MatrixView(
                matrix: $matrixB,
                matrixIndex: 1,
                highlightedCol: selectedResultCol,
                cellSize: cellSize,
                animatingCells: false
            ) { row, col in
                onCellTapped(1, row, col)
            }
        }
    }

    private var multiplicationSymbol: some View {
        Text("×")
            .font(.system(size: 24, weight: .bold, design: .rounded))
            .foregroundStyle(.secondary)
            .frame(width: 38, height: 38)
            .background(MultrixTheme.card, in: Circle())
            .overlay(Circle().strokeBorder(MultrixTheme.hairline, lineWidth: 1))
    }

    private var animationTargetArea: some View {
        VStack(spacing: 6) {
            Text("Animation Stage")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(MultrixTheme.card.opacity(0.65))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(
                                isAnimating ? MultrixTheme.selected.opacity(0.65) : MultrixTheme.hairline,
                                style: StrokeStyle(lineWidth: isAnimating ? 1.5 : 1, dash: [5, 4])
                            )
                    )

                if !isAnimating {
                    VStack(spacing: 6) {
                        Image(systemName: "play.circle")
                            .font(.title2)
                            .foregroundStyle(MultrixTheme.selected.opacity(0.75))
                        Text("Tap Animate below\nto watch Row × Col\nmultiply here")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(12)
                }
            }
            .frame(width: 172, height: max(CGFloat(sharedDimension) * 52, 190))
            .background(
                GeometryReader { geo in
                    Color.clear
                        .onAppear {
                            onAnimationAreaChanged(geo.frame(in: .named(MatrixCoordinateSpace.name)))
                        }
                        .onChange(of: geo.frame(in: .named(MatrixCoordinateSpace.name))) { _, newValue in
                            onAnimationAreaChanged(newValue)
                        }
                }
            )
        }
    }

    private var animationTargetAreaPhone: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(MultrixTheme.card.opacity(0.65))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(
                            isAnimating ? MultrixTheme.selected.opacity(0.65) : MultrixTheme.hairline,
                            style: StrokeStyle(lineWidth: 1, dash: [5, 4])
                        )
                )

            if !isAnimating {
                Text("Animation Stage — tap Animate to watch pairs multiply here")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
            }
        }
        .frame(height: isAnimating ? max(CGFloat(sharedDimension) * 56 + 80, 220) : 56)
        .background(
            GeometryReader { geo in
                Color.clear
                    .onAppear {
                        onAnimationAreaChanged(geo.frame(in: .named(MatrixCoordinateSpace.name)))
                    }
                    .onChange(of: geo.frame(in: .named(MatrixCoordinateSpace.name))) { _, newValue in
                        onAnimationAreaChanged(newValue)
                    }
            }
        )
    }
}
