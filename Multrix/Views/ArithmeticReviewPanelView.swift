//
//  ArithmeticReviewPanelView.swift
//  Multrix
//

import SwiftUI

struct ArithmeticReviewPanelView: View {
    let historyEntries: [ArithmeticHistoryEntry]
    @Binding var sortOption: HistorySortOption

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("History")
                        .font(.headline)
                    if !historyEntries.isEmpty {
                        Text("\(historyEntries.count) \(historyEntries.count == 1 ? "problem" : "problems") saved")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Picker("Sort", selection: $sortOption) {
                    ForEach(HistorySortOption.allCases) { option in
                        Text(option.title).tag(option)
                    }
                }
                .pickerStyle(.menu)
            }

            if historyEntries.isEmpty {
                HStack(spacing: 10) {
                    Image(systemName: "clock.arrow.circlepath")
                        .foregroundStyle(.secondary)
                    Text("Reveal an answer or tap New Problem to save equations here for review.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 6)
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(historyEntries.prefix(20)) { item in
                        ArithmeticHistoryEntryRowView(entry: item)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .multrixCard(padding: 16, cornerRadius: 18)
    }
}

private struct ArithmeticHistoryEntryRowView: View {
    let entry: ArithmeticHistoryEntry

    var body: some View {
        HStack(spacing: 10) {
            HStack(spacing: 6) {
                Text(entry.lhsDisplay)
                    .font(.subheadline.weight(.medium).monospacedDigit())
                Text(entry.operation.symbol)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(entry.operation.operatorColor)
                Text(entry.rhsDisplay)
                    .font(.subheadline.weight(.medium).monospacedDigit())
            }

            Spacer()

            Text("= \(entry.answerDisplay)")
                .font(.subheadline.weight(.semibold).monospacedDigit())
                .foregroundStyle(MultrixTheme.result)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(MultrixTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}
