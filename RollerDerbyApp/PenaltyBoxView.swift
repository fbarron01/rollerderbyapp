//
//  PenaltyBoxView.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// PenaltyBoxView.swift
// (SwiftUI file)

// PenaltyBoxView.swift
// (SwiftUI file)

// PenaltyBoxView.swift
// (SwiftUI file)

//
//  PenaltyBoxView.swift
//

import SwiftUI

struct PenaltyBoxView: View {

    @EnvironmentObject var gameSync: GameSyncService
    @EnvironmentObject var penaltyBoxTimer: PenaltyBoxTimerEngine   // NEW FIX

    @State private var remaining1 = 30
    @State private var remaining2 = 30
    @State private var remaining3 = 30

    @State private var running1 = false
    @State private var running2 = false
    @State private var running3 = false

    @State private var player1: String?
    @State private var player2: String?
    @State private var player3: String?

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {

                Text("Penalty Box")
                    .font(.largeTitle)
                    .padding(.top, 20)

                // SLOT 1
                penaltySlotRow(
                    slotLabel: "Slot 1",
                    remaining: remaining1,
                    running: running1,
                    selectedPlayer: $player1,
                    onStart: { running1 = true },
                    onPause: { running1 = false },
                    onReset: { running1 = false; remaining1 = 30 }
                )

                // SLOT 2
                penaltySlotRow(
                    slotLabel: "Slot 2",
                    remaining: remaining2,
                    running: running2,
                    selectedPlayer: $player2,
                    onStart: { running2 = true },
                    onPause: { running2 = false },
                    onReset: { running2 = false; remaining2 = 30 }
                )

                // SLOT 3
                penaltySlotRow(
                    slotLabel: "Slot 3",
                    remaining: remaining3,
                    running: running3,
                    selectedPlayer: $player3,
                    onStart: { running3 = true },
                    onPause: { running3 = false },
                    onReset: { running3 = false; remaining3 = 30 }
                )

                Divider().padding(.vertical)

                // GLOBAL CONTROLS
                HStack(spacing: 20) {
                    Button("Pause All") {
                        running1 = false
                        running2 = false
                        running3 = false
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Resume All") {
                        if remaining1 > 0 { running1 = true }
                        if remaining2 > 0 { running2 = true }
                        if remaining3 > 0 { running3 = true }
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Reset All") {
                        running1 = false; remaining1 = 30
                        running2 = false; remaining2 = 30
                        running3 = false; remaining3 = 30

                        player1 = nil
                        player2 = nil
                        player3 = nil
                    }
                    .buttonStyle(.bordered)
                }

                Spacer()
            }
            .padding()
        }
        .onReceive(penaltyBoxTimer.$tick) { _ in
            tickTimers()
        }
        .navigationTitle("Penalty Box")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func tickTimers() {
        if running1 && remaining1 > 0 { remaining1 -= 1 }
        if running2 && remaining2 > 0 { remaining2 -= 1 }
        if running3 && remaining3 > 0 { remaining3 -= 1 }
    }

    // MARK: - UI layout for each slot row
    @ViewBuilder
    private func penaltySlotRow(
        slotLabel: String,
        remaining: Int,
        running: Bool,
        selectedPlayer: Binding<String?>,
        onStart: @escaping () -> Void,
        onPause: @escaping () -> Void,
        onReset: @escaping () -> Void
    ) -> some View {

        VStack(alignment: .leading, spacing: 6) {

            // Label + Player Picker
            HStack {
                Text(slotLabel)
                    .font(.headline)

                Spacer()

                Menu {
                    ForEach(gameSync.gameState.players, id: \.id) { p in
                        Button("\(p.name) #\(p.number)") {
                            selectedPlayer.wrappedValue = "\(p.name) #\(p.number)"
                        }
                    }
                    Button("Clear") { selectedPlayer.wrappedValue = nil }
                } label: {
                    Text(selectedPlayer.wrappedValue ?? "Assign Player")
                        .padding(6)
                        .background(Color.blue.opacity(0.15))
                        .cornerRadius(6)
                }
            }

            HStack {
                Text("\(remaining)s")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(remaining == 0 ? .red : .primary)

                Spacer()

                if running {
                    Button("Pause", action: onPause)
                        .buttonStyle(.borderedProminent)
                } else {
                    Button(remaining == 30 ? "Start" : "Resume", action: onStart)
                        .buttonStyle(.borderedProminent)
                }

                Button("Reset", action: onReset)
                    .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
