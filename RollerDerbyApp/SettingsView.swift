//
//  SettingsView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// SettingsView.swift
// (SwiftUI file)

import SwiftUI
import UIKit

struct SettingsView: View {
    @EnvironmentObject var gameSync: GameSyncService
    
    @State private var showExportAlert = false
    @State private var exportURL: URL?
    
    var body: some View {
        Form {
            Button("Export Game to PDF") {
                let exporter = PDFExportService()
                exporter.exportGameToPDF(gameState: gameSync.gameState) { url in
                    DispatchQueue.main.async {
                        exportURL = url
                        showExportAlert = (url != nil)
                    }
                }
            }
            
            //Button("Force Publish State") {
            //gameSync.publishState()
            //}
            
            Button("Reset Game (clears penalties & slots)") {
                let gid = gameSync.gameState.gameId
                gameSync.initGame(gameId: gid)
            }
        }
        .navigationTitle("Settings")
        .alert(isPresented: $showExportAlert) {
            Alert(title: Text("Exported"), message: Text("PDF exported to: \(exportURL?.path ?? "unknown")"), dismissButton: .default(Text("OK")))
        }
    }
    
}
