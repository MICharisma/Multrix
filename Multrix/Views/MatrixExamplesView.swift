//
//  MatrixExamplesView.swift
//  Multrix
//

import SwiftUI

struct MatrixExamplesView: View {
    var onTryInCalculator: (MatrixUseExample) -> Void = { _ in }

    @State private var selectedDomain: MatrixDomain? = nil
    @State private var searchText = ""
    @State private var selectedExample: MatrixUseExample? = nil

    private let columns = [
        GridItem(.adaptive(minimum: 320, maximum: 480), spacing: 14, alignment: .top)
    ]

    private var filteredExamples: [MatrixUseExample] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return MatrixExamplesCatalog.all.filter { item in
            if let selectedDomain, item.domain != selectedDomain {
                return false
            }
            guard !query.isEmpty else { return true }
            let numberToken = "#\(item.number)"
            return item.title.localizedCaseInsensitiveContains(query)
                || item.subfield.localizedCaseInsensitiveContains(query)
                || item.summary.localizedCaseInsensitiveContains(query)
                || item.eli5.localizedCaseInsensitiveContains(query)
                || item.rowsMeaning.localizedCaseInsensitiveContains(query)
                || item.colsMeaning.localizedCaseInsensitiveContains(query)
                || item.operationNote.localizedCaseInsensitiveContains(query)
                || item.exampleNote.localizedCaseInsensitiveContains(query)
                || item.concreteExample.matrixALabel.localizedCaseInsensitiveContains(query)
                || item.concreteExample.matrixBLabel.localizedCaseInsensitiveContains(query)
                || numberToken.localizedCaseInsensitiveContains(query)
                || "\(item.number)" == query
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                headerBanner
                searchField
                domainFilterBar

                if filteredExamples.isEmpty {
                    ContentUnavailableView(
                        "No Matching Examples",
                        systemImage: "magnifyingglass",
                        description: Text("Try searching for a field like robotics, quantum, graphics, or #42.")
                    )
                    .padding(.vertical, 36)
                    .frame(maxWidth: .infinity)
                } else {
                    HStack {
                        Text(resultsLabel)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("Tap a card for details or Try in Calculator")
                            .font(.caption)
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.horizontal, 2)

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(filteredExamples) { example in
                            MatrixExampleCard(
                                example: example,
                                onOpenDetail: { selectedExample = example },
                                onTryInCalculator: { onTryInCalculator(example) }
                            )
                        }
                    }
                }
            }
            .frame(maxWidth: MultrixTheme.matrixMaxWidth)
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 28)
            .frame(maxWidth: .infinity)
        }
        .background(MultrixTheme.canvas.ignoresSafeArea())
        .sheet(item: $selectedExample) { example in
            MatrixExampleDetailSheet(
                example: example,
                onSelect: { selectedExample = $0 },
                onTryInCalculator: { chosen in
                    selectedExample = nil
                    onTryInCalculator(chosen)
                }
            )
        }
    }

    private var resultsLabel: String {
        let count = filteredExamples.count
        if selectedDomain == nil && searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Showing all \(count) examples"
        }
        return "\(count) \(count == 1 ? "example" : "examples") found"
    }

    // MARK: - Subviews

    private var headerBanner: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Text("99 Uses of Matrices")
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                Text("Real ways grids of numbers power science, engineering, math, and computing—each with an ELI5 guide and a live matrix you can try right now.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            Button {
                let pool = filteredExamples.isEmpty ? MatrixExamplesCatalog.all : filteredExamples
                selectedExample = pool.randomElement()
            } label: {
                Label("Surprise Me", systemImage: "dice")
                    .font(.subheadline.weight(.semibold))
            }
            .buttonStyle(.borderedProminent)
            .tint(.indigo)
        }
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)

            TextField("Search 99 uses (e.g. robotics, Markov, Sobel, #60)…", text: $searchText)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear search")
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
        .background(MultrixTheme.card, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(MultrixTheme.hairline, lineWidth: 1)
        )
    }

    private var domainFilterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                filterChip(
                    title: "All",
                    count: MatrixExamplesCatalog.all.count,
                    icon: "square.grid.2x2.fill",
                    color: .indigo,
                    isSelected: selectedDomain == nil
                ) {
                    withAnimation(.snappy) { selectedDomain = nil }
                }

                ForEach(MatrixDomain.allCases) { domain in
                    filterChip(
                        title: domain.title,
                        count: MatrixExamplesCatalog.count(for: domain),
                        icon: domain.systemImage,
                        color: domain.color,
                        isSelected: selectedDomain == domain
                    ) {
                        withAnimation(.snappy) { selectedDomain = domain }
                    }
                }
            }
            .padding(.vertical, 2)
        }
    }

    private func filterChip(
        title: String,
        count: Int,
        icon: String,
        color: Color,
        isSelected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption.weight(.semibold))
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text("\(count)")
                    .font(.caption.weight(.bold).monospacedDigit())
                    .opacity(isSelected ? 0.85 : 0.7)
            }
            .foregroundStyle(isSelected ? Color.white : color)
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? color : MultrixTheme.card)
            )
            .overlay(
                Capsule()
                    .strokeBorder(isSelected ? color : color.opacity(0.28), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct MatrixExampleCard: View {
    let example: MatrixUseExample
    let onOpenDetail: () -> Void
    let onTryInCalculator: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 11) {
            Button(action: onOpenDetail) {
                VStack(alignment: .leading, spacing: 11) {
                    HStack(spacing: 8) {
                        Text(String(format: "#%02d", example.number))
                            .font(.caption.weight(.bold).monospacedDigit())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(example.domain.color, in: Capsule())

                        Label(example.domain.title, systemImage: example.domain.systemImage)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(example.domain.color)

                        Spacer(minLength: 4)

                        Text(example.matrixShape)
                            .font(.caption2.weight(.bold).monospacedDigit())
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(MultrixTheme.subtleSurface, in: Capsule())
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text(example.title)
                            .font(.system(.headline, design: .rounded).weight(.bold))
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.leading)

                        Text(example.subfield)
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.secondary)
                    }

                    Text(example.summary)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.leading)

                    VStack(alignment: .leading, spacing: 5) {
                        Label("ELI5 · Explain Like I'm 5", systemImage: "lightbulb.fill")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(.orange)

                        Text(example.eli5)
                            .font(.footnote)
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(11)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.orange.opacity(0.08), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .strokeBorder(Color.orange.opacity(0.22), lineWidth: 1)
                    )

                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 6) {
                            Text("Rows:")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(MultrixTheme.matrixA)
                            Text(example.rowsMeaning)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        HStack(spacing: 6) {
                            Text("Cols:")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(MultrixTheme.matrixB)
                            Text(example.colsMeaning)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(MultrixTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Divider()

            HStack(alignment: .center, spacing: 10) {
                MiniMatrixGridView(
                    values: example.exampleMatrix,
                    accent: MultrixTheme.matrixA,
                    compact: true
                )

                VStack(alignment: .leading, spacing: 3) {
                    Text(example.concreteExample.matrixALabel)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(MultrixTheme.matrixA)
                        .lineLimit(1)

                    Text(example.exampleNote)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 4)

                Button(action: onTryInCalculator) {
                    Label("Try", systemImage: "play.fill")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .foregroundStyle(.white)
                        .background(example.domain.color, in: Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Try \(example.title) in Calculator")
                .accessibilityIdentifier("use.try.\(example.number)")
            }
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .multrixCard(padding: 16, cornerRadius: 16)
    }
}

private struct MatrixExampleDetailSheet: View {
    @Environment(\.dismiss) private var dismiss
    let example: MatrixUseExample
    let onSelect: (MatrixUseExample) -> Void
    let onTryInCalculator: (MatrixUseExample) -> Void

    private var previousExample: MatrixUseExample? {
        guard example.number > 1 else { return nil }
        return MatrixExamplesCatalog.all[example.number - 2]
    }

    private var nextExample: MatrixUseExample? {
        guard example.number < MatrixExamplesCatalog.all.count else { return nil }
        return MatrixExamplesCatalog.all[example.number]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(spacing: 8) {
                        Text(String(format: "#%02d of 99", example.number))
                            .font(.caption.weight(.bold).monospacedDigit())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(example.domain.color, in: Capsule())

                        Label(example.domain.title, systemImage: example.domain.systemImage)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(example.domain.color)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(example.domain.color.opacity(0.12), in: Capsule())

                        Spacer()

                        Text("Shape \(example.matrixShape)")
                            .font(.caption.weight(.bold).monospacedDigit())
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(MultrixTheme.subtleSurface, in: Capsule())
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text(example.title)
                            .font(.system(.title, design: .rounded).weight(.bold))
                        Text(example.subfield)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.secondary)
                    }

                    Text(example.summary)
                        .font(.body)
                        .fixedSize(horizontal: false, vertical: true)

                    concreteExampleCard

                    VStack(alignment: .leading, spacing: 8) {
                        Label("Explain Like I'm 5", systemImage: "lightbulb.fill")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.orange)

                        Text(example.eli5)
                            .font(.body)
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Color.orange.opacity(0.09), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color.orange.opacity(0.28), lineWidth: 1)
                    )

                    VStack(alignment: .leading, spacing: 12) {
                        Text("How the Matrix Is Structured")
                            .font(.headline)

                        HStack(alignment: .top, spacing: 10) {
                            Text("Rows")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(MultrixTheme.matrixA)
                                .frame(width: 48, alignment: .leading)
                            Text(example.rowsMeaning)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                        }

                        Divider()

                        HStack(alignment: .top, spacing: 10) {
                            Text("Cols")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(MultrixTheme.matrixB)
                                .frame(width: 48, alignment: .leading)
                            Text(example.colsMeaning)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multrixCard(padding: 16, cornerRadius: 16)

                    VStack(alignment: .leading, spacing: 8) {
                        Label("In Action", systemImage: "bolt.fill")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(MultrixTheme.result)
                        Text(example.operationNote)
                            .font(.system(.callout, design: .rounded).weight(.semibold))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multrixCard(padding: 16, cornerRadius: 16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(MultrixTheme.result.opacity(0.35), lineWidth: 1)
                    )

                    HStack(spacing: 12) {
                        Button {
                            if let previousExample { onSelect(previousExample) }
                        } label: {
                            Label("Previous", systemImage: "chevron.left")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .disabled(previousExample == nil)

                        Button {
                            if let nextExample { onSelect(nextExample) }
                        } label: {
                            HStack(spacing: 4) {
                                Text("Next")
                                Image(systemName: "chevron.right")
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(example.domain.color)
                        .disabled(nextExample == nil)
                    }
                    .padding(.top, 4)
                }
                .padding(20)
            }
            .background(MultrixTheme.canvas.ignoresSafeArea())
            .navigationTitle("Matrix Use #\(example.number)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private var concreteExampleCard: some View {
        let concrete = example.concreteExample
        let product = concrete.product()

        return VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Label("Try This Matrix", systemImage: "square.grid.3x3.fill")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(MultrixTheme.matrixA)

                Spacer()

                Text("\(concrete.rowsA)×\(concrete.shared) × \(concrete.shared)×\(concrete.colsB)")
                    .font(.caption2.weight(.bold).monospacedDigit())
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(MultrixTheme.subtleSurface, in: Capsule())
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .center, spacing: 12) {
                    labeledMiniMatrix(
                        title: concrete.matrixALabel,
                        values: concrete.matrixA,
                        accent: MultrixTheme.matrixA
                    )

                    Text("×")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(.secondary)

                    labeledMiniMatrix(
                        title: concrete.matrixBLabel,
                        values: concrete.matrixB,
                        accent: MultrixTheme.matrixB
                    )

                    Text("=")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(.secondary)

                    labeledMiniMatrix(
                        title: "Result",
                        values: product,
                        accent: MultrixTheme.result
                    )
                }
                .padding(.vertical, 2)
            }

            Text(concrete.note)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Button {
                onTryInCalculator(example)
            } label: {
                Label("Try in Calculator", systemImage: "play.square.stack.fill")
                    .font(.subheadline.weight(.bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
            }
            .buttonStyle(.borderedProminent)
            .tint(example.domain.color)
            .accessibilityIdentifier("detail.tryInCalculator")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .multrixCard(padding: 16, cornerRadius: 16)
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(MultrixTheme.matrixA.opacity(0.32), lineWidth: 1.25)
        )
    }

    private func labeledMiniMatrix(title: String, values: [[Int]], accent: Color) -> some View {
        VStack(spacing: 5) {
            Text(title)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(accent)
                .lineLimit(1)

            MiniMatrixGridView(values: values, accent: accent, compact: false)
        }
    }
}

private struct MiniMatrixGridView: View {
    let values: [[Int]]
    let accent: Color
    let compact: Bool

    var body: some View {
        let cellSize: CGFloat = compact ? 20 : 30
        let fontSize: CGFloat = compact ? 10 : 13

        HStack(spacing: compact ? 3 : 5) {
            bracket(leading: true)

            VStack(spacing: compact ? 2 : 4) {
                ForEach(Array(values.enumerated()), id: \.offset) { _, row in
                    HStack(spacing: compact ? 2 : 4) {
                        ForEach(Array(row.enumerated()), id: \.offset) { _, value in
                            Text("\(value)")
                                .font(.system(size: fontSize, weight: .bold, design: .rounded))
                                .monospacedDigit()
                                .lineLimit(1)
                                .minimumScaleFactor(0.55)
                                .foregroundStyle(.primary)
                                .frame(minWidth: cellSize, minHeight: cellSize)
                                .padding(.horizontal, compact ? 2 : 3)
                                .background(
                                    accent.opacity(0.11),
                                    in: RoundedRectangle(cornerRadius: compact ? 4 : 6, style: .continuous)
                                )
                        }
                    }
                }
            }

            bracket(leading: false)
        }
    }

    private func bracket(leading: Bool) -> some View {
        let width: CGFloat = compact ? 4 : 5
        return UnevenRoundedRectangle(
            topLeadingRadius: leading ? 3 : 0,
            bottomLeadingRadius: leading ? 3 : 0,
            bottomTrailingRadius: leading ? 0 : 3,
            topTrailingRadius: leading ? 0 : 3
        )
        .stroke(accent.opacity(0.65), lineWidth: compact ? 1.5 : 2)
        .frame(width: width)
        .mask(
            HStack(spacing: 0) {
                if leading {
                    Rectangle().frame(width: width * 0.85)
                    Spacer(minLength: 0)
                } else {
                    Spacer(minLength: 0)
                    Rectangle().frame(width: width * 0.85)
                }
            }
        )
    }
}

#Preview {
    MatrixExamplesView()
}
