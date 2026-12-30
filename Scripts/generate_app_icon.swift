#!/usr/bin/env swift
import AppKit
import CoreGraphics
import Foundation

// Renders Light, Dark, and Tinted 1024x1024 opaque PNG app icons for Multrix.

struct Palette {
    let bgTop: NSColor
    let bgBottom: NSColor
    let grid: NSColor
    let bracket: NSColor
    let cellNeutral: NSColor
    let cellStroke: NSColor
    let rowAccent: NSColor
    let colAccent: NSColor
    let centerAccent: NSColor
    let centerGlow: NSColor
    let multiplyGlyph: NSColor
    let dotTint: NSColor
    let shadow: NSColor
}

func hex(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1.0) -> NSColor {
    NSColor(srgbRed: r / 255.0, green: g / 255.0, blue: b / 255.0, alpha: a)
}

let lightPalette = Palette(
    bgTop: hex(247, 249, 253),       // crisp cool ivory-alabaster
    bgBottom: hex(232, 238, 248),
    grid: hex(150, 166, 192, 0.22),
    bracket: hex(24, 34, 52),        // deep slate ink
    cellNeutral: hex(255, 255, 255),
    cellStroke: hex(196, 208, 226),
    rowAccent: hex(46, 124, 246),    // Multrix blue
    colAccent: hex(245, 134, 36),    // Multrix orange
    centerAccent: hex(34, 181, 115), // Multrix green result
    centerGlow: hex(34, 181, 115, 0.26),
    multiplyGlyph: hex(255, 255, 255),
    dotTint: hex(172, 186, 208),
    shadow: hex(20, 32, 56, 0.12)
)

let darkPalette = Palette(
    bgTop: hex(22, 29, 44),          // midnight slate navy
    bgBottom: hex(12, 16, 26),
    grid: hex(88, 108, 144, 0.18),
    bracket: hex(232, 238, 248),
    cellNeutral: hex(34, 44, 66),
    cellStroke: hex(62, 78, 110),
    rowAccent: hex(68, 144, 255),
    colAccent: hex(255, 152, 56),
    centerAccent: hex(46, 204, 132),
    centerGlow: hex(46, 204, 132, 0.34),
    multiplyGlyph: hex(255, 255, 255),
    dotTint: hex(102, 120, 154),
    shadow: hex(0, 0, 0, 0.42)
)

let tintedPalette = Palette(
    bgTop: hex(34, 34, 36),
    bgBottom: hex(16, 16, 18),
    grid: hex(255, 255, 255, 0.08),
    bracket: hex(255, 255, 255),
    cellNeutral: hex(255, 255, 255, 0.14),
    cellStroke: hex(255, 255, 255, 0.28),
    rowAccent: hex(255, 255, 255, 0.50),
    colAccent: hex(255, 255, 255, 0.72),
    centerAccent: hex(255, 255, 255),
    centerGlow: hex(255, 255, 255, 0.24),
    multiplyGlyph: hex(22, 22, 24),
    dotTint: hex(255, 255, 255, 0.40),
    shadow: hex(0, 0, 0, 0.30)
)

func renderIcon(palette: Palette, outputURL: URL) throws {
    let size = 1024
    guard let cs = CGColorSpace(name: CGColorSpace.sRGB),
          let ctx = CGContext(
              data: nil,
              width: size,
              height: size,
              bitsPerComponent: 8,
              bytesPerRow: 0,
              space: cs,
              bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
          ) else {
        fatalError("Failed to create CGContext")
    }

    ctx.setAllowsAntialiasing(true)
    ctx.setShouldAntialias(true)

    // 1. Background gradient
    if let grad = CGGradient(colorsSpace: cs, colors: [palette.bgTop.cgColor, palette.bgBottom.cgColor] as CFArray, locations: [0, 1]) {
        ctx.drawLinearGradient(grad, start: CGPoint(x: 512, y: 1024), end: CGPoint(x: 512, y: 0), options: [])
    }

    // 2. Subtle mathematical grid
    ctx.saveGState()
    ctx.setStrokeColor(palette.grid.cgColor)
    ctx.setLineWidth(2.0)
    let step: CGFloat = 112
    var p: CGFloat = 64
    while p < 1024 {
        ctx.move(to: CGPoint(x: p, y: 0)); ctx.addLine(to: CGPoint(x: p, y: 1024))
        ctx.move(to: CGPoint(x: 0, y: p)); ctx.addLine(to: CGPoint(x: 1024, y: p))
        p += step
    }
    ctx.strokePath()
    ctx.restoreGState()

    // 3. Iconic left & right square matrix brackets [   ]
    let bTop: CGFloat = 824
    let bBot: CGFloat = 200
    let bLeft: CGFloat = 152
    let bRight: CGFloat = 872
    let lip: CGFloat = 62

    ctx.saveGState()
    ctx.setStrokeColor(palette.bracket.cgColor)
    ctx.setLineWidth(34)
    ctx.setLineCap(.round)
    ctx.setLineJoin(.round)

    // Left bracket
    ctx.move(to: CGPoint(x: bLeft + lip, y: bTop))
    ctx.addLine(to: CGPoint(x: bLeft, y: bTop))
    ctx.addLine(to: CGPoint(x: bLeft, y: bBot))
    ctx.addLine(to: CGPoint(x: bLeft + lip, y: bBot))
    // Right bracket
    ctx.move(to: CGPoint(x: bRight - lip, y: bTop))
    ctx.addLine(to: CGPoint(x: bRight, y: bTop))
    ctx.addLine(to: CGPoint(x: bRight, y: bBot))
    ctx.addLine(to: CGPoint(x: bRight - lip, y: bBot))
    ctx.strokePath()
    ctx.restoreGState()

    // 4. 3x3 matrix cells with active blue row, orange column, and emerald green intersection
    let cellSize: CGFloat = 156
    let gap: CGFloat = 34
    let gridSpan = cellSize * 3 + gap * 2
    let originX = (1024 - gridSpan) * 0.5
    let originY = (1024 - gridSpan) * 0.5

    // Subtle row & column highlight bands behind the cells
    let midRowY = originY + cellSize + gap
    let midColX = originX + cellSize + gap

    ctx.saveGState()
    let rowBand = CGPath(roundedRect: CGRect(x: originX - 18, y: midRowY - 14, width: gridSpan + 36, height: cellSize + 28), cornerWidth: 42, cornerHeight: 42, transform: nil)
    ctx.addPath(rowBand)
    ctx.setFillColor(palette.rowAccent.withAlphaComponent(0.14).cgColor)
    ctx.fillPath()

    let colBand = CGPath(roundedRect: CGRect(x: midColX - 14, y: originY - 18, width: cellSize + 28, height: gridSpan + 36), cornerWidth: 42, cornerHeight: 42, transform: nil)
    ctx.addPath(colBand)
    ctx.setFillColor(palette.colAccent.withAlphaComponent(0.14).cgColor)
    ctx.fillPath()
    ctx.restoreGState()

    for row in 0..<3 {
        for col in 0..<3 {
            let x = originX + CGFloat(col) * (cellSize + gap)
            let y = originY + CGFloat(row) * (cellSize + gap)
            let rect = CGRect(x: x, y: y, width: cellSize, height: cellSize)
            let rounded = CGPath(roundedRect: rect, cornerWidth: 34, cornerHeight: 34, transform: nil)

            let isCenter = (row == 1 && col == 1)
            let isRow = (row == 1 && col != 1)
            let isCol = (col == 1 && row != 1)

            if isCenter {
                // Soft emerald glow behind intersection cell
                ctx.saveGState()
                let glowRect = rect.insetBy(dx: -16, dy: -16)
                ctx.addPath(CGPath(roundedRect: glowRect, cornerWidth: 46, cornerHeight: 46, transform: nil))
                ctx.setFillColor(palette.centerGlow.cgColor)
                ctx.fillPath()
                ctx.restoreGState()
            }

            ctx.saveGState()
            ctx.setShadow(offset: CGSize(width: 0, height: -8), blur: 18, color: palette.shadow.cgColor)
            ctx.addPath(rounded)
            let fillColor: NSColor = isCenter ? palette.centerAccent : (isRow ? palette.rowAccent : (isCol ? palette.colAccent : palette.cellNeutral))
            ctx.setFillColor(fillColor.cgColor)
            ctx.fillPath()
            ctx.restoreGState()

            if !isCenter && !isRow && !isCol {
                ctx.saveGState()
                ctx.addPath(rounded)
                ctx.setStrokeColor(palette.cellStroke.cgColor)
                ctx.setLineWidth(5)
                ctx.strokePath()
                // Crisp minimal matrix entry dot
                let dotR: CGFloat = 15
                ctx.setFillColor(palette.dotTint.cgColor)
                ctx.fillEllipse(in: CGRect(x: rect.midX - dotR, y: rect.midY - dotR, width: dotR * 2, height: dotR * 2))
                ctx.restoreGState()
            } else if isRow || isCol {
                // Subtle inner pill bar suggesting numeric value in highlighted row/col
                ctx.saveGState()
                let barW: CGFloat = 58
                let barH: CGFloat = 16
                let barRect = CGRect(x: rect.midX - barW * 0.5, y: rect.midY - barH * 0.5, width: barW, height: barH)
                ctx.addPath(CGPath(roundedRect: barRect, cornerWidth: 8, cornerHeight: 8, transform: nil))
                ctx.setFillColor(NSColor.white.withAlphaComponent(0.92).cgColor)
                ctx.fillPath()
                ctx.restoreGState()
            } else if isCenter {
                // Bold crisp multiplication glyph '×'
                ctx.saveGState()
                ctx.setStrokeColor(palette.multiplyGlyph.cgColor)
                ctx.setLineWidth(20)
                ctx.setLineCap(.round)
                let r: CGFloat = 34
                ctx.move(to: CGPoint(x: rect.midX - r, y: rect.midY - r))
                ctx.addLine(to: CGPoint(x: rect.midX + r, y: rect.midY + r))
                ctx.move(to: CGPoint(x: rect.midX - r, y: rect.midY + r))
                ctx.addLine(to: CGPoint(x: rect.midX + r, y: rect.midY - r))
                ctx.strokePath()
                ctx.restoreGState()
            }
        }
    }

    guard let cgImage = ctx.makeImage(),
          let png = NSBitmapImageRep(cgImage: cgImage).representation(using: .png, properties: [:]) else {
        fatalError("PNG encoding failed")
    }
    try png.write(to: outputURL)
    print("Multrix: wrote \(outputURL.lastPathComponent) (\(cgImage.width)x\(cgImage.height))")
}

let repoRoot = URL(fileURLWithPath: "/Users/michaelschwab/1 Projects/Multrix/Multrix")
let iconDir = repoRoot.appendingPathComponent("Multrix/Assets.xcassets/AppIcon.appiconset")
try renderIcon(palette: lightPalette, outputURL: iconDir.appendingPathComponent("AppIcon-Light.png"))
try renderIcon(palette: darkPalette, outputURL: iconDir.appendingPathComponent("AppIcon-Dark.png"))
try renderIcon(palette: tintedPalette, outputURL: iconDir.appendingPathComponent("AppIcon-Tinted.png"))
