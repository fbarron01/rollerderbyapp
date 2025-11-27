//
//  DashboardView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// DashboardView.swift
// (SwiftUI file)

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var gameSync: GameSyncService
    @EnvironmentObject var parseAuth: ParseAuthService

    @State private var gameIdInput: String = "my_game_1"

    var body: some View {
        List {
            Section(header: Text("Game")) {
                HStack {
                    TextField("Game ID", text: $gameIdInput).textFieldStyle(.roundedBorder)
                    Button("Init") {
                        gameSync.initGame(gameId: gameIdInput.trimmingCharacters(in: .whitespacesAndNewlines))
                    }
                }
                Text("Current Game ID: \(gameSync.gameState.gameId)")
                Text("Last update: \(gameSync.gameState.stateUpdatedAt.description)")
            }

            Section {
                NavigationLink("Jam Timer", destination: JamTimerView())
                NavigationLink("Penalty Box", destination: PenaltyBoxView())
                NavigationLink("Penalty Tracker", destination: PenaltyTrackerView())
                NavigationLink("Players", destination: PlayerListView())
                NavigationLink("Settings", destination: SettingsView())
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Dashboard")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Logout") {
                    Task {
                        do {
                            try await parseAuth.logout()
                        } catch {
                            print("logout failed \(error)")
                        }
                    }
                }
            }
        }
    }
}
