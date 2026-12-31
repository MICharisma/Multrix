//
//  CalculationBreakdownView.swift
//  Multrix
//
//  Created by Mike Schwab on 1/13/26.
//

import SwiftUI

struct CalculationBreakdownView: View {
    let matrixA: Matrix
    let matrixB: Matrix
    let resultRow: Int
    let resultCol: Int
    let resultValue: Int
    let onAnimateTapped: () -> Void
    let onAnimateAllTapped: () -> Void
    let onAnimateRandomTapped: () -> Void
    let isAnimatingSequence: Bool

    private var sharedDimension: Int { matrixA.cols }

    private var products: [Int] {
        (0..<sharedDimension).map { k in
            (matrixA.values[resultRow][k] ?? 0) * (matrixB.values[k][resultCol] ?? 0)
        }
    }

    private var sumExpression: String {
        products.enumerated().map { index, value in
            if index == 0 { return "\(value)" }
            return value < 0 ? "− \(abs(value))" : "+ \(value)"
        }.joined(separator: " ")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Result[R\(resultRow + 1), C\(resultCol + 1)]")
                        .font(.headline)
                        .foregroundStyle(MultrixTheme.selected)

                    HStack(spacing: 4) {
                        Text("Row \(resultRow + 1) of A")
                            .foregroundStyle(MultrixTheme.matrixA)
                        Text("·")
                            .foregroundStyle(.secondary)
                        Text("Col \(resultCol + 1) of B")
                            .foregroundStyle(MultrixTheme.matrixB)
                    }
                    .font(.caption.weight(.semibold))
                }

                Spacer()

                Text("\(resultValue)")
                    .font(.system(.title2, design: .rounded).weight(.bold))
                    .monospacedDigit()
                    .foregroundStyle(MultrixTheme.result)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(MultrixTheme.result.opacity(0.12), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }

            VStack(spacing: 6) {
                ForEach(0..<sharedDimension, id: \.self) { k in
                    let a = matrixA.values[resultRow][k] ?? 0
                    let b = matrixB.values[k][resultCol] ?? 0
                    let product = a * b

                    HStack(spacing: 8) {
                        Text("Step \(k + 1)")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .frame(width: 42, alignment: .leading)

                        Text("\(a)")
                            .font(.system(.callout, design: .rounded).weight(.bold))
                            .monospacedDigit()
                            .foregroundStyle(MultrixTheme.matrixA)
                            .frame(minWidth: 28)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(MultrixTheme.matrixA.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))

                        Text("×")
                            .foregroundStyle(.secondary)

                        Text("\(b)")
                            .font(.system(.callout, design: .rounded).weight(.bold))
                            .monospacedDigit()
                            .foregroundStyle(MultrixTheme.matrixB)
                            .frame(minWidth: 28)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(MultrixTheme.matrixB.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))

                        Text("=")
                            .foregroundStyle(.secondary)

                        Spacer(minLength: 4)

                        Text("\(product)")
                            .font(.system(.callout, design: .rounded).weight(.bold))
                            .monospacedDigit()
                    }
                }
            }

            Divider()

            HStack(spacing: 6) {
                Text("Sum")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(sumExpression)
                    .font(.system(.caption, design: .rounded).weight(.medium))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.55)
                Spacer(minLength: 4)
                Text("= \(resultValue)")
                    .font(.system(.subheadline, design: .rounded).weight(.bold))
                    .monospacedDigit()
                    .foregroundStyle(MultrixTheme.result)
            }

            VStack(spacing: 8) {
                Button(action: onAnimateTapped) {
                    Label("Animate Cell [R\(resultRow + 1), C\(resultCol + 1)]", systemImage: "play.fill")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(MultrixTheme.selected)
                .disabled(isAnimatingSequence)

                HStack(spacing: 8) {
                    Button(action: onAnimateAllTapped) {
                        Label("Animate All", systemImage: "list.number")
                            .font(.caption.weight(.semibold))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(MultrixTheme.selected)
                    .disabled(isAnimatingSequence)

                    Button(action: onAnimateRandomTapped) {
                        Label("Random Order", systemImage: "shuffle")
                            .font(.caption.weight(.semibold))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(MultrixTheme.selected)
                    .disabled(isAnimatingSequence)
                }
            }
            .padding(.top, 2)
        }
        .multrixCard(padding: 16, cornerRadius: 16)
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(MultrixTheme.selected.opacity(0.35), lineWidth: 1.25)
        )
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("result.breakdown")
    }
}
