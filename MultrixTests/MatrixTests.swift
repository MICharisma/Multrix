//
//  MatrixTests.swift
//  MultrixTests
//
//  Created by Codex on 3/8/25.
//

import Testing
@testable import Multrix

@Suite("NumberComplexity")
struct NumberComplexityTests {
    @Test(arguments: [
        (NumberComplexity.basic, "Basic", "Most numbers under 5"),
        (NumberComplexity.moderate, "Moderate", "Numbers 0-9"),
        (NumberComplexity.significant, "Significant", "Some 2-digit numbers"),
        (NumberComplexity.ultra, "Ultra", "Numbers 0-99"),
    ])
    func titleAndDescription(mapping: (NumberComplexity, String, String)) {
        #expect(mapping.0.title == mapping.1)
        #expect(mapping.0.description == mapping.2)
    }

    @Test("randomValue stays in expected range")
    func randomValueRange() {
        for complexity in NumberComplexity.allCases {
            for _ in 0..<100 {
                let value = complexity.randomValue()
                switch complexity {
                case .basic, .moderate:
                    #expect((0...9).contains(value))
                case .significant:
                    #expect((0...99).contains(value))
                case .ultra:
                    #expect((0...99).contains(value))
                }
            }
        }
    }
}

@Suite("Matrix")
struct MatrixTests {
    @Test("initializer creates one missing cell and correct dimensions")
    func initHasSingleNil() {
        let rows = 3
        let cols = 4
        let matrix = Matrix(rows: rows, cols: cols, complexity: .moderate)

        #expect(matrix.values.count == rows)
        #expect(matrix.values.allSatisfy { $0.count == cols })

        let nilCount = matrix.values.flatMap { $0 }.filter { $0 == nil }.count
        #expect(nilCount == 1)
    }

    @Test("isComplete reflects when values are filled")
    func isCompleteTracksValues() {
        var matrix = Matrix(rows: 2, cols: 2, complexity: .basic)
        #expect(matrix.isComplete == false)

        matrix.values = Array(repeating: Array(repeating: 1, count: 2), count: 2)
        #expect(matrix.isComplete == true)

        matrix.values[1][1] = nil
        #expect(matrix.isComplete == false)
    }

    @Test("exactValues initializer loads complete matrix with exact dimensions and entries")
    func exactValuesInitializer() {
        let grid = [[1, 1], [1, 0]]
        let matrix = Matrix(exactValues: grid)

        #expect(matrix.rows == 2)
        #expect(matrix.cols == 2)
        #expect(matrix.isComplete == true)
        #expect(matrix.values == [[1, 1], [1, 0]])
    }
}

@Suite("MatrixExamplesCatalog")
struct MatrixExamplesCatalogTests {
    @Test("contains exactly 99 unique examples across all four domains")
    func catalogHas99CompleteExamples() {
        let all = MatrixExamplesCatalog.all
        #expect(all.count == 99)
        #expect(all.map(\.number) == Array(1...99))
        #expect(Set(all.map(\.title)).count == 99)
        #expect(Set(all.map(\.eli5)).count == 99)

        for domain in MatrixDomain.allCases {
            #expect(MatrixExamplesCatalog.count(for: domain) >= 20)
        }

        for item in all {
            #expect(!item.title.isEmpty)
            #expect(!item.subfield.isEmpty)
            #expect(!item.matrixShape.isEmpty)
            #expect(!item.summary.isEmpty)
            #expect(item.eli5.count >= 80)
            #expect(!item.rowsMeaning.isEmpty)
            #expect(!item.colsMeaning.isEmpty)
            #expect(!item.operationNote.isEmpty)
            #expect(!item.exampleNote.isEmpty)
        }
    }

    @Test("all 99 matrix uses have valid, consistent, finite concrete example matrices")
    func all99UsesHaveValidConcreteMatrices() {
        let all = MatrixExamplesCatalog.all
        #expect(all.count == 99)

        for item in all {
            let concrete = item.concreteExample
            let matrixA = concrete.matrixA
            let matrixB = concrete.matrixB

            #expect(!matrixA.isEmpty, "Use #\(item.number) (\(item.title)) has empty matrixA")
            #expect(!matrixB.isEmpty, "Use #\(item.number) (\(item.title)) has empty matrixB")

            let rowsA = matrixA.count
            let colsA = matrixA.first?.count ?? 0
            let rowsB = matrixB.count
            let colsB = matrixB.first?.count ?? 0

            // 2x2 or 3x3 example matrix A, compatible partner matrix/vector B within calculator bounds (1...6)
            #expect((2...3).contains(rowsA), "Use #\(item.number) matrixA rows \(rowsA) out of 2...3")
            #expect((2...3).contains(colsA), "Use #\(item.number) matrixA cols \(colsA) out of 2...3")
            #expect(rowsA == colsA, "Use #\(item.number) matrixA should be square 2x2 or 3x3")
            #expect(colsA == rowsB, "Use #\(item.number) inner dimensions mismatch: \(colsA) != \(rowsB)")
            #expect((1...3).contains(colsB), "Use #\(item.number) matrixB cols \(colsB) out of 1...3")

            // Consistent row/column lengths
            #expect(matrixA.allSatisfy { $0.count == colsA }, "Use #\(item.number) ragged matrixA")
            #expect(matrixB.allSatisfy { $0.count == colsB }, "Use #\(item.number) ragged matrixB")

            // Finite, bounded, non-trivial entries
            let flatA = matrixA.flatMap { $0 }
            let flatB = matrixB.flatMap { $0 }
            #expect(flatA.allSatisfy { Double($0).isFinite && abs($0) <= 99 })
            #expect(flatB.allSatisfy { Double($0).isFinite && abs($0) <= 99 })
            #expect(flatA.contains { $0 != 0 }, "Use #\(item.number) matrixA is all zeros")
            #expect(flatB.contains { $0 != 0 }, "Use #\(item.number) matrixB is all zeros")

            // Product consistency & finite output
            let product = concrete.product()
            #expect(product.count == rowsA)
            #expect(product.allSatisfy { $0.count == colsB })
            #expect(product.flatMap { $0 }.allSatisfy { Double($0).isFinite })
            if item.number != 6 {
                // Every example except #6 (stoichiometric null space S·x = 0) produces a non-zero product
                #expect(product.flatMap { $0 }.contains { $0 != 0 }, "Use #\(item.number) (\(item.title)) product is unexpectedly all zeros")
            }

            // Labels & 1-line explanatory note
            #expect(!concrete.matrixALabel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            #expect(!concrete.matrixBLabel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            #expect(concrete.note.trimmingCharacters(in: .whitespacesAndNewlines).count >= 25)
        }
    }

    @Test("signature matrix use examples produce mathematically authentic results")
    func signatureExamplesMathVerification() {
        let byNumber = Dictionary(uniqueKeysWithValues: MatrixExamplesCatalog.all.map { ($0.number, $0) })

        // #5 Leslie population matrix
        #expect(byNumber[5]?.exampleMatrix == [[0, 2, 1], [1, 0, 0], [0, 1, 0]])
        #expect(byNumber[5]?.concreteExample.product() == [[16], [10], [6]])

        // #6 Stoichiometric CaCO3 -> CaO + CO2 null space
        #expect(byNumber[6]?.concreteExample.product() == [[0], [0], [0]])

        // #52 Scaled 45-degree rotation squared -> 90-degree rotation
        #expect(byNumber[52]?.exampleMatrix == [[1, -1], [1, 1]])
        #expect(byNumber[52]?.concreteExample.product() == [[0, -2], [2, 0]])

        // #53 Horizontal shear
        #expect(byNumber[53]?.exampleMatrix == [[1, 2], [0, 1]])
        #expect(byNumber[53]?.concreteExample.product() == [[2, 3], [1, 1]])

        // #54 Markov weather transition squared (x10 -> percentages)
        #expect(byNumber[54]?.exampleMatrix == [[8, 2], [5, 5]])
        #expect(byNumber[54]?.concreteExample.product() == [[74, 26], [65, 35]])

        // #58 Graph adjacency matrix squared counts 2-hop walks
        #expect(byNumber[58]?.exampleMatrix == [[0, 1, 1], [1, 0, 1], [1, 1, 0]])
        #expect(byNumber[58]?.concreteExample.product() == [[2, 1, 1], [1, 2, 1], [1, 1, 2]])

        // #60 Fibonacci matrix [[1,1],[1,0]] advancing [5,3] -> [8,5]
        #expect(byNumber[60]?.exampleMatrix == [[1, 1], [1, 0]])
        #expect(byNumber[60]?.concreteExample.product() == [[8], [5]])

        // #78 Sobel edge kernel
        #expect(byNumber[78]?.exampleMatrix == [[-1, 0, 1], [-2, 0, 2], [-1, 0, 1]])
        #expect(byNumber[78]?.concreteExample.product() == [[4, 4, 4], [8, 8, 8], [4, 4, 4]])

        // #85 RGB -> YCbCr pure white gives Y=100, Cb=0, Cr=0
        #expect(byNumber[85]?.concreteExample.product() == [[100], [0], [0]])

        // #97 Word embeddings dot product similarity
        #expect(byNumber[97]?.concreteExample.product() == [[25], [22], [0]])
    }
}
