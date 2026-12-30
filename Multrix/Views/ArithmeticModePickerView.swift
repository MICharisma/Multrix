//
//  ArithmeticModePickerView.swift
//  Multrix
//

import SwiftUI

struct ArithmeticModePickerView: View {
    @Binding var displayMode: ArithmeticDisplayMode

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Number Scale")
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Text(scaleDescription)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Picker("Number Scale", selection: $displayMode) {
                ForEach(ArithmeticDisplayMode.allCases, id: \.self) { mode in
                    Text(mode.title).tag(mode)
                }
            }
            .pickerStyle(.segmented)
        }
        .multrixCard(padding: 14, cornerRadius: 16)
    }

    private var scaleDescription: String {
        switch displayMode {
        case .full: "Exact values"
        case .thousands: "Values in thousands (K)"
        case .millions: "Values in millions (M)"
        }
    }
}
