//
//  PDFExportService.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// PDFExportService.swift
// (Swift file)

import UIKit
import Foundation

class PDFExportService {
    func exportGameToPDF(gameState: GameState, completion: @escaping (URL?) -> Void) {
        let pageWidth: CGFloat = 612
        let pageHeight: CGFloat = 792
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = [
            kCGPDFContextCreator as String: "RollerDerbyApp",
            kCGPDFContextAuthor as String: "NSO"
        ]
        let renderer = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight), format: format)
        let data = renderer.pdfData { ctx in
            ctx.beginPage()
            var y: CGFloat = 36
            let left: CGFloat = 36
            let lh: CGFloat = 18

            let title = "Game Export — \(gameState.gameId)"
            title.draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.boldSystemFont(ofSize: 20)])
            y += 28

            "Jam \(gameState.jamNumber) • \(gameState.jamActive ? "Active" : "Paused") • \(timeString(gameState.jamSecondsLeft))".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.systemFont(ofSize: 14)])
            y += lh*1.5

            "Players:".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.boldSystemFont(ofSize: 16)])
            y += lh
            for p in gameState.players {
                "\(p.name) #\(p.number) (\(p.teamColor))".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.systemFont(ofSize: 12)])
                y += lh
            }

            y += lh
            "Penalty Box:".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.boldSystemFont(ofSize: 16)])
            y += lh
            for s in gameState.slots {
                let text = s.active ? "\(s.playerName ?? "Unknown") — \(s.remainingSeconds)s" : "Slot \(s.id + 1): empty"
                text.draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.systemFont(ofSize: 12)])
                y += lh
            }

            y += lh
            "Penalties:".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.boldSystemFont(ofSize: 16)])
            y += lh
            for pen in gameState.penalties {
                "\(pen.playerName) — \(pen.penaltyType) — Jam \(pen.jamNumber) • \(pen.timeServedSeconds)s".draw(at: CGPoint(x: left, y: y), withAttributes: [.font: UIFont.systemFont(ofSize: 12)])
                y += lh
                if y > pageHeight - 72 {
                    ctx.beginPage()
                    y = 36
                }
            }
        }

        let url = FileManager.default.temporaryDirectory.appendingPathComponent("derby_export_\(UUID().uuidString).pdf")
        do {
            try data.write(to: url)
            completion(url)
        } catch {
            print("PDF write error: \(error)")
            completion(nil)
        }
    }

    private func timeString(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}
