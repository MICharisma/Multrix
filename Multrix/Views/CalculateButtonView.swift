//
//  CalculateButtonView.swift
//  Multrix
//

import SwiftUI

struct CalculateButtonView: View {
    let canCalculate: Bool
    let showIncompleteMessage: Bool
    let onCalculate: () -> Void

    var body: some View {
        Button(action: onCalculate) {
            Label("Multiply", systemImage: "equal.circle.fill")
                .font(.headline)
                .padding(.horizontal, 22)
                .padding(.vertical, 12)
        }
        .buttonStyle(.borderedProminent)
        .tint(MultrixTheme.matrixA)
        .accessibilityIdentifier("calculate.multiply")
        .disabled(!canCalculate)
    }
}

#Preview("Can Calculate") {
    CalculateButtonView(
        canCalculate: true,
        showIncompleteMessage: false,
        onCalculate: {}
    )
}
