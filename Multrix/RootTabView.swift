//
//  RootTabView.swift
//  Multrix
//

import SwiftUI
import SwiftData

struct RootTabView: View {
    @State private var selectedTab: Int
    @State private var exampleLoadRequest: MatrixExampleLoadRequest? = nil

    init() {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-preview-uses") {
            _selectedTab = State(initialValue: 3)
        } else if ProcessInfo.processInfo.arguments.contains("-preview-matrix") {
            _selectedTab = State(initialValue: 2)
        } else {
            _selectedTab = State(initialValue: 0)
        }
        #else
        _selectedTab = State(initialValue: 0)
        #endif
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            ArithmeticPracticeView(
                title: "Addition & Subtraction",
                operations: [.addition, .subtraction],
                historyGroup: "addSub"
            )
            .tabItem {
                Label("Add/Sub", systemImage: "plusminus")
            }
            .tag(0)

            ArithmeticPracticeView(
                title: "Multiplication & Division",
                operations: [.multiplication, .division],
                historyGroup: "mulDiv"
            )
            .tabItem {
                Label("Mul/Div", systemImage: "multiply")
            }
            .tag(1)

            ContentView(exampleLoadRequest: $exampleLoadRequest)
                .tabItem {
                    Label("Matrix", systemImage: "square.grid.3x3")
                }
                .tag(2)

            MatrixExamplesView(onTryInCalculator: { example in
                exampleLoadRequest = MatrixExampleLoadRequest(example: example)
                selectedTab = 2
            })
                .tabItem {
                    Label("99 Uses", systemImage: "sparkles.rectangle.stack")
                }
                .tag(3)
        }
    }
}

#Preview {
    let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: ArithmeticHistoryEntry.self, configurations: configuration)
    RootTabView()
        .modelContainer(container)
}
