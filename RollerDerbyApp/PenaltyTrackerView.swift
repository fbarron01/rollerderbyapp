//
//  PenaltyTrackerView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// PenaltyTrackerView.swift
// (SwiftUI file)

import SwiftUI

struct PenaltyTrackerView: View {
    @EnvironmentObject var gameSync: GameSyncService
    @State private var selectedPlayerId: String?
    @State private var penaltyType: String = "Minor"
    @State private var jamNumber: Int = 1

    var body: some View {
        VStack {
            Form {
                Picker("Player", selection: $selectedPlayerId) {
                    Text("Select...").tag(String?.none)
                    ForEach(gameSync.gameState.players) { p in
                        Text("\(p.name) #\(p.number)").tag(Optional(p.id))
                    }
                }

                Picker("Type", selection: $penaltyType) {
                    Text("Minor").tag("Minor")
                    Text("Major").tag("Major")
                    Text("Other").tag("Other")
                }.pickerStyle(.segmented)

                Stepper("Jam \(jamNumber)", value: $jamNumber, in: 1...99)

                Button("Add Penalty") {
                    addPenalty()
                }
            }

            List(gameSync.gameState.penalties.reversed()) { pen in
                VStack(alignment: .leading) {
                    Text("\(pen.playerName) — \(pen.penaltyType)")
                    Text("Jam \(pen.jamNumber) • served \(pen.timeServedSeconds)s")
                        .font(.caption)
                }
            }
        }
        .navigationTitle("Penalty Tracker")
    }

    func addPenalty() {
        guard let pid = selectedPlayerId,
              let player = gameSync.gameState.players.first(where: { $0.id == pid }) else { return }

        let pen = PenaltyModel(playerId: player.id, playerName: player.name, penaltyType: penaltyType, jamNumber: jamNumber)
        gameSync.recordPenalty(pen)
    }
}
