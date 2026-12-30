import SwiftUI

enum MultrixTheme {
    static let canvas = Color(.systemGroupedBackground)
    static let card = Color(.secondarySystemGroupedBackground)
    static let subtleSurface = Color(.tertiarySystemGroupedBackground)
    static let hairline = Color.primary.opacity(0.08)

    static let matrixA = Color.blue
    static let matrixB = Color.purple
    static let result = Color.green
    static let selected = Color.orange
    static let missing = Color.indigo
    static let changed = Color.red

    static let arithmeticMaxWidth: CGFloat = 680
    static let matrixMaxWidth: CGFloat = 940

    static func matrixCellSize(maxCols: Int, isRegularWidth: Bool, availableWidth: CGFloat = 1024, showsStageBeside: Bool = false) -> CGFloat {
        if isRegularWidth {
            if showsStageBeside && availableWidth < 920 {
                switch maxCols {
                case ...3: return 48
                case 4: return 44
                case 5: return 38
                default: return 34
                }
            }
            switch maxCols {
            case ...4: return 50
            case 5: return 44
            default: return 38
            }
        } else {
            switch maxCols {
            case ...3: return 50
            case 4: return 44
            case 5: return 38
            default: return 34
            }
        }
    }
}

struct MultrixCardModifier: ViewModifier {
    var padding: CGFloat = 18
    var cornerRadius: CGFloat = 18

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(MultrixTheme.card)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(MultrixTheme.hairline, lineWidth: 1)
            )
    }
}

extension View {
    func multrixCard(padding: CGFloat = 18, cornerRadius: CGFloat = 18) -> some View {
        modifier(MultrixCardModifier(padding: padding, cornerRadius: cornerRadius))
    }
}
