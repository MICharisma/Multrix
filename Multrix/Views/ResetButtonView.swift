//
//  ResetButtonView.swift
//  Multrix
//

import SwiftUI

struct ResetButtonView: View {
    let onReset: () -> Void

    var body: some View {
        Button(action: onReset) {
            Label("New Matrices", systemImage: "arrow.counterclockwise")
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
        }
        .buttonStyle(.bordered)
        .accessibilityIdentifier("reset.matrices")
    }
}

#Preview {
    ResetButtonView(onReset: {})
}
